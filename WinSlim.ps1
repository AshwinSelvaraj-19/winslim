<#
.SYNOPSIS
    WinSlim — a Windows 10 / 11 debloat & tweaks utility.
.DESCRIPTION
    A single-file PowerShell tool with a simple GUI. Pick what you want,
    click Run, and it does it — with a log of everything.

    Tabs:
      Debloat — remove preinstalled bloatware apps (safe list pre-checked)
      Tweaks  — disable telemetry, ads, background apps, and more
      Install — install common apps with winget
      Log     — everything the tool did, live

    Safety:
      - Must run as Administrator (it tells you if you are not).
      - "Create Restore Point" button — use it before you change anything.
      - "Preview" shows what WOULD happen without doing it.
      - Every action checks first (already removed = skipped), so running
        WinSlim twice is safe.
      - Xbox / gaming apps and Mail are listed but OFF by default.

    Run it:
      Right-click the file > Run with PowerShell (as Administrator), or
      in an admin PowerShell window:  .\WinSlim.ps1
    One-liner (once this file is in a GitHub repo, raw URL):
      irm https://raw.githubusercontent.com/xi3ju/winslim/main/WinSlim.ps1 | iex

    Windows 10 and 11. No downloads except the apps you choose to install.
#>

#Requires -Version 5.1
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# ---------------- safety: must be admin ----------------
$script:IsAdmin = ([Security.Principal.WindowsPrincipal] `
    [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole( `
    [Security.Principal.WindowsBuiltInRole]::Administrator)

# ---------------- logging ----------------
$script:LogDir = Join-Path $env:TEMP 'WinSlim'
if (-not (Test-Path $script:LogDir)) { New-Item -ItemType Directory -Path $script:LogDir -Force | Out-Null }
$script:LogFile = Join-Path $script:LogDir ("winslim-{0:yyyyMMdd-HHmm}.log" -f (Get-Date))
$script:LogBox = $null

function Write-Log {
    param([string]$Message, [string]$Level = 'INFO')
    $line = "[{0:HH:mm:ss}] [{1}] {2}" -f (Get-Date), $Level, $Message
    Add-Content -Path $script:LogFile -Value $line
    if ($null -ne $script:LogBox) {
        $script:LogBox.AppendText("$line`r`n")
    }
}

# ---------------- data: bloatware apps ----------------
# Name = what you see, Pattern = Appx package name fragment,
# Safe = checked by default. Gaming / Mail apps are OFF by default.
$script:DebloatApps = @(
    @{ Name = '3D Viewer';               Pattern = 'Microsoft.3DViewer';              Safe = $true  }
    @{ Name = 'Mixed Reality Portal';    Pattern = 'Microsoft.MixedReality.Portal';   Safe = $true  }
    @{ Name = 'Skype';                   Pattern = 'Microsoft.SkypeApp';               Safe = $true  }
    @{ Name = 'Groove Music';            Pattern = 'Microsoft.ZuneMusic';              Safe = $true  }
    @{ Name = 'Movies & TV';             Pattern = 'Microsoft.ZuneVideo';              Safe = $true  }
    @{ Name = 'Maps';                    Pattern = 'Microsoft.WindowsMaps';            Safe = $true  }
    @{ Name = 'Weather';                 Pattern = 'Microsoft.BingWeather';            Safe = $true  }
    @{ Name = 'News';                    Pattern = 'Microsoft.BingNews';               Safe = $true  }
    @{ Name = 'Microsoft News';          Pattern = 'Microsoft.MicrosoftNews';          Safe = $true  }
    @{ Name = 'Get Help';                Pattern = 'Microsoft.GetHelp';                Safe = $true  }
    @{ Name = 'Get Started (Tips)';      Pattern = 'Microsoft.Getstarted';             Safe = $true  }
    @{ Name = 'Office Hub';              Pattern = 'Microsoft.MicrosoftOfficeHub';     Safe = $true  }
    @{ Name = 'Solitaire Collection';    Pattern = 'Microsoft.MicrosoftSolitaireCollection'; Safe = $true }
    @{ Name = 'People';                  Pattern = 'Microsoft.People';                 Safe = $true  }
    @{ Name = 'Feedback Hub';            Pattern = 'Microsoft.WindowsFeedbackHub';     Safe = $true  }
    @{ Name = 'Phone Link (Your Phone)'; Pattern = 'Microsoft.YourPhone';              Safe = $true  }
    @{ Name = 'Candy Crush Saga';        Pattern = 'king.com.CandyCrushSaga';          Safe = $true  }
    @{ Name = 'Candy Crush Soda Saga';   Pattern = 'king.com.CandyCrushSodaSaga';      Safe = $true  }
    @{ Name = 'Spotify';                 Pattern = 'SpotifyAB.SpotifyMusic';           Safe = $true  }
    @{ Name = 'TikTok';                  Pattern = 'TikTok';                           Safe = $true  }
    @{ Name = 'Instagram';               Pattern = 'Instagram';                        Safe = $true  }
    @{ Name = 'Facebook';                Pattern = 'Facebook';                         Safe = $true  }
    @{ Name = 'Disney+';                 Pattern = 'Disney.37853FC22B2CE';             Safe = $true  }
    @{ Name = 'Clipchamp';               Pattern = 'Microsoft.Clipchamp';              Safe = $false }
    @{ Name = 'Mail & Calendar';         Pattern = 'Microsoft.WindowsCommunicationsApps'; Safe = $false }
    @{ Name = 'Cortana';                 Pattern = 'Microsoft.549981C3F5F10';          Safe = $false }
    @{ Name = 'Xbox App';                Pattern = 'Microsoft.XboxApp';                Safe = $false }
    @{ Name = 'Xbox Game Bar';           Pattern = 'Microsoft.XboxGamingOverlay';      Safe = $false }
    @{ Name = 'Xbox Identity Provider';  Pattern = 'Microsoft.XboxIdentityProvider';   Safe = $false }
)

# ---------------- data: tweaks ----------------
# Id = internal key, Checked = on by default
$script:Tweaks = @(
    @{ Id = 'telemetry';  Name = 'Disable Telemetry (diagnostics & data collection)'; Checked = $true  }
    @{ Id = 'consumer';   Name = 'Stop Windows auto-installing games & apps (Candy Crush etc.)'; Checked = $true }
    @{ Id = 'startads';   Name = 'Disable Start menu ads & suggestions';               Checked = $true  }
    @{ Id = 'bgapps';     Name = 'Disable background apps';                             Checked = $true  }
    @{ Id = 'adid';       Name = 'Disable advertising ID';                              Checked = $true  }
    @{ Id = 'activity';   Name = 'Disable Activity History / Timeline';                 Checked = $true  }
    @{ Id = 'extensions'; Name = 'Show file extensions in Explorer';                    Checked = $true  }
    @{ Id = 'location';   Name = 'Disable location tracking';                           Checked = $false }
    @{ Id = 'cortana';    Name = 'Disable Cortana';                                     Checked = $true  }
    @{ Id = 'onedrive';   Name = 'Uninstall OneDrive';                                  Checked = $false }
    @{ Id = 'hibernate';  Name = 'Disable hibernation (frees disk space)';             Checked = $false }
    @{ Id = 'gamedvr';    Name = 'Disable Game DVR / Game Bar recording';               Checked = $false }
    @{ Id = 'darkmode';   Name = 'Turn on Dark mode';                                   Checked = $false }
    # --- Windows 10 FPS / gaming tweaks (from the verified Downloads.rar pack) ---
    @{ Id = 'fps-opt';        Name = 'FPS Optimization (SystemResponsiveness = 1)';          Checked = $true  }
    @{ Id = 'fullscreen-fix'; Name = 'Fullscreen Optimizations fix (GameDVR)';               Checked = $true  }
    @{ Id = 'monitor-latency'; Name = 'Monitor Latency Tolerance = 0';                       Checked = $true  }
    @{ Id = 'usb-suspend';    Name = 'Disable USB Selective Suspend';                         Checked = $true  }
    @{ Id = 'net-throttle';   Name = 'Disable Network Throttling (full bandwidth for games)'; Checked = $true  }
    @{ Id = 'win10-faster';   Name = 'Faster Windows (AskVG: timeouts + Copy/Move To menu)';  Checked = $false }
    @{ Id = 'responsiveness'; Name = 'Increase Responsiveness (shorter waits, faster menus)'; Checked = $false }
    @{ Id = 'priority-sep';   Name = 'Win32 Priority Separation 0x36 (foreground boost)';     Checked = $false }
    @{ Id = 'page-combining'; Name = 'Disable Page Combining (memory)';                      Checked = $false }
    @{ Id = 'mem-compression'; Name = 'Disable Memory Compression';                          Checked = $false }
    @{ Id = 'iolatencycap';   Name = 'Disable IoLatencyCap on all services';                  Checked = $false }
    @{ Id = 'storport-idle';  Name = 'Disable StorPort Idle Power Management';                Checked = $false }
)

# ---------------- data: apps to install (winget) ----------------
$script:InstallApps = @(
    @{ Name = 'VS Code';          WingetId = 'Microsoft.VisualStudioCode';  Checked = $true  }
    @{ Name = 'Git';              WingetId = 'Git.Git';                     Checked = $true  }
    @{ Name = '7-Zip';            WingetId = '7zip.7zip';                   Checked = $true  }
    @{ Name = 'Windows Terminal'; WingetId = 'Microsoft.WindowsTerminal';   Checked = $true  }
    @{ Name = 'Google Chrome';    WingetId = 'Google.Chrome';               Checked = $false }
    @{ Name = 'Mozilla Firefox';  WingetId = 'Mozilla.Firefox';             Checked = $false }
    @{ Name = 'Python 3.12';      WingetId = 'Python.Python.3.12';          Checked = $false }
    @{ Name = 'VLC';              WingetId = 'VideoLAN.VLC';                Checked = $false }
    @{ Name = 'Notepad++';        WingetId = 'Notepad++.Notepad++';         Checked = $false }
    @{ Name = 'Discord';          WingetId = 'Discord.Discord';             Checked = $false }
    @{ Name = 'Steam';            WingetId = 'Valve.Steam';                 Checked = $false }
    @{ Name = 'PowerToys';        WingetId = 'Microsoft.PowerToys';         Checked = $false }
)

# ---------------- helpers ----------------
function Set-RegValue {
    param([string]$Path, [string]$Name, [object]$Value, [string]$Type = 'DWord')
    if (-not (Test-Path $Path)) { New-Item -Path $Path -Force | Out-Null }
    Set-ItemProperty -Path $Path -Name $Name -Value $Value -Type $Type -Force
}

function Set-ServiceOff {
    param([string]$Name)
    $svc = Get-Service -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $svc) { Write-Log "service $Name not present, skipped"; return }
    if ($svc.Status -eq 'Running') {
        Stop-Service -Name $Name -Force -ErrorAction SilentlyContinue
    }
    Set-Service -Name $Name -StartupType Disabled -ErrorAction SilentlyContinue
    Write-Log "service $Name disabled"
}

# ---------------- debloat ----------------
function Remove-BloatwareApp {
    param([string]$Pattern, [string]$DisplayName, [switch]$DryRun)
    if (-not (Get-Command Get-AppxPackage -ErrorAction SilentlyContinue)) {
        Write-Log 'Appx commands not available on this system — app removal skipped' 'WARN'
        return
    }
    $found = Get-AppxPackage -AllUsers "*$Pattern*" -ErrorAction SilentlyContinue
    $prov = Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName -like "*$Pattern*" }
    if (-not $found -and -not $prov) {
        Write-Log "$DisplayName — not installed, skipped"
        return
    }
    if ($DryRun) {
        Write-Log "[DRY RUN] would remove $DisplayName"
        return
    }
    foreach ($pkg in $found) {
        try {
            Remove-AppxPackage -Package $pkg.PackageFullName -AllUsers -ErrorAction Stop
            Write-Log "removed $DisplayName ($($pkg.PackageFullName))"
        } catch {
            Write-Log "could not remove $($pkg.PackageFullName): $($_.Exception.Message)" 'WARN'
        }
    }
    foreach ($p in $prov) {
        try {
            Remove-AppxProvisionedPackage -Online -PackageName $p.PackageName -ErrorAction Stop | Out-Null
            Write-Log "removed provisioned $DisplayName"
        } catch {
            Write-Log "could not remove provisioned $($p.PackageName): $($_.Exception.Message)" 'WARN'
        }
    }
}

# ---------------- tweaks ----------------
function Apply-Tweak {
    param([string]$Id, [switch]$DryRun)
    if ($DryRun) { Write-Log "[DRY RUN] would apply tweak: $Id"; return }
    switch ($Id) {
        'telemetry' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' 'AllowTelemetry' 0
            Set-RegValue 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection' 'AllowTelemetry' 0
            Set-ServiceOff 'DiagTrack'
            Set-ServiceOff 'dmwappushservice'
            Write-Log 'telemetry disabled'
        }
        'consumer' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent' 'DisableWindowsConsumerFeatures' 1
            Write-Log 'consumer features (auto-install of games/apps) disabled'
        }
        'startads' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-338388Enabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-353694Enabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-353696Enabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'ShowSyncProviderNotifications' 0
            Write-Log 'Start ads & suggestions disabled'
        }
        'bgapps' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' 'GlobalUserDisabled' 1
            Write-Log 'background apps disabled'
        }
        'adid' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo' 'Enabled' 0
            Write-Log 'advertising ID disabled'
        }
        'activity' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'PublishUserActivities' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'UploadUserActivities' 0
            Write-Log 'Activity History disabled'
        }
        'extensions' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'HideFileExt' 0
            Write-Log 'file extensions will now show in Explorer'
        }
        'location' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors' 'DisableLocation' 1
            Write-Log 'location tracking disabled'
        }
        'cortana' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search' 'AllowCortana' 0
            Write-Log 'Cortana disabled'
        }
        'onedrive' {
            $od = Join-Path $env:SystemRoot 'System32\OneDriveSetup.exe'
            if (Test-Path $od) {
                Start-Process $od -ArgumentList '/uninstall' -Wait -NoNewWindow
                Write-Log 'OneDrive uninstalled'
            } else {
                Write-Log 'OneDrive setup not found, skipped' 'WARN'
            }
        }
        'hibernate' {
            Start-Process 'powercfg.exe' -ArgumentList '/hibernate off' -Wait -NoNewWindow
            Write-Log 'hibernation disabled'
        }
        'gamedvr' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR' 'AppCaptureEnabled' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR' 'AllowGameDVR' 0
            Write-Log 'Game DVR disabled'
        }
        'darkmode' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize' 'AppsUseLightTheme' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize' 'SystemUsesLightTheme' 0
            Write-Log 'Dark mode on'
        }
        # --- Windows 10 FPS / gaming tweaks (values copied from the verified Downloads.rar pack) ---
        'fps-opt' {
            Set-RegValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile' 'SystemResponsiveness' 1
            Write-Log 'FPS optimization applied (SystemResponsiveness = 1)'
        }
        'fullscreen-fix' {
            Set-RegValue 'HKCU:\System\GameConfigStore' 'GameDVR_FSEBehaviorMode' 2
            Set-RegValue 'HKCU:\System\GameConfigStore' 'GameDVR_HonorUserFSEBehaviorMode' 1
            Set-RegValue 'HKCU:\System\GameConfigStore' 'GameDVR_FSEBehavior' 2
            Set-RegValue 'HKCU:\System\GameConfigStore' 'GameDVR_DXGIHonorFSEWindowsCompatible' 1
            Write-Log 'fullscreen optimizations fix applied'
        }
        'monitor-latency' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Services\DXGKrnl' 'MonitorLatencyTolerance' 0
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Services\DXGKrnl' 'MonitorRefreshLatencyTolerance' 0
            Write-Log 'monitor latency tolerance set to 0'
        }
        'usb-suspend' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Services\USB' 'DisableSelectiveSuspend' 1
            Write-Log 'USB selective suspend disabled'
        }
        'net-throttle' {
            # Set-ItemProperty cannot write a DWORD above 0x7FFFFFFF, so this
            # one value goes through the .NET registry API instead.
            [Microsoft.Win32.Registry]::SetValue(
                'HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile',
                'NetworkThrottlingIndex',
                [uint32]4294967295,
                [Microsoft.Win32.RegistryValueKind]::DWord)
            Write-Log 'network throttling disabled (NetworkThrottlingIndex = max)'
        }
        'win10-faster' {
            # AskVG "Run To Make Windows Faster": Copy/Move To menu + snappier timeouts
            if (-not (Test-Path 'HKCR:\')) {
                New-PSDrive -Name HKCR -PSProvider Registry -Root HKEY_CLASSES_ROOT -ErrorAction SilentlyContinue | Out-Null
            }
            Set-RegValue 'HKCR:\AllFilesystemObjects\shellex\ContextMenuHandlers\Copy To' '(Default)' '{C2FBB630-2971-11D1-A18C-00C04FD75D13}' 'String'
            Set-RegValue 'HKCR:\AllFilesystemObjects\shellex\ContextMenuHandlers\Move To' '(Default)' '{C2FBB631-2971-11D1-A18C-00C04FD75D13}' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'AutoEndTasks' '1' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'HungAppTimeout' '1000' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'MenuShowDelay' '0' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'WaitToKillAppTimeout' '2000' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'LowLevelHooksTimeout' 1000
            Set-RegValue 'HKCU:\Control Panel\Mouse' 'MouseHoverTime' '8' 'String'
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'NoLowDiskSpaceChecks' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'LinkResolveIgnoreLinkInfo' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'NoResolveSearch' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'NoResolveTrack' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'NoInternetOpenWith' 1
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control' 'WaitToKillServiceTimeout' '2000' 'String'
            Write-Log 'AskVG faster-Windows tweaks applied'
        }
        'responsiveness' {
            # "Increase Responsiveness" minus SystemResponsiveness: fps-opt owns that
            # key (1), this file set it to 0 — including both would fight over it.
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'MenuShowDelay' '0' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'WaitToKillAppTimeout' '5000' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'HungAppTimeout' '4000' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'AutoEndTasks' '1' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'LowLevelHooksTimeout' 4096
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'WaitToKillServiceTimeout' '2000' 'String'
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control' 'WaitToKillServiceTimeout' '2000' 'String'
            Write-Log 'responsiveness timeouts applied'
        }
        'priority-sep' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl' 'Win32PrioritySeparation' 54
            Write-Log 'Win32PrioritySeparation set to 0x36'
        }
        'page-combining' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management' 'DisablePageCombining' 1
            Write-Log 'page combining disabled'
        }
        'mem-compression' {
            try {
                Disable-MMAgent -MemoryCompression -ErrorAction Stop
                Write-Log 'memory compression disabled'
            } catch {
                Write-Log "could not disable memory compression: $($_.Exception.Message)" 'WARN'
            }
        }
        'iolatencycap' {
            $keys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Services' -Recurse -ErrorAction SilentlyContinue |
                Where-Object { $_.Property -contains 'IoLatencyCap' }
            foreach ($k in $keys) {
                try { Set-ItemProperty -Path $k.PSPath -Name 'IoLatencyCap' -Value 0 -Type DWord -Force -ErrorAction Stop }
                catch { Write-Log "could not set IoLatencyCap on $($k.Name)" 'WARN' }
            }
            Write-Log "IoLatencyCap set to 0 on $(@($keys).Count) service key(s)"
        }
        'storport-idle' {
            $keys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Enum' -Recurse -ErrorAction SilentlyContinue |
                Where-Object { $_.Name -match 'StorPort$' }
            $done = 0
            foreach ($k in $keys) {
                try {
                    Set-ItemProperty -Path $k.PSPath -Name 'EnableIdlePowerManagement' -Value 0 -Type DWord -Force -ErrorAction Stop
                    $done++
                } catch {
                    Write-Log "could not set StorPort idle on $($k.Name) (key may be protected)" 'WARN'
                }
            }
            Write-Log "StorPort idle power management disabled on $done key(s)"
        }
        default { Write-Log "unknown tweak: $Id" 'WARN' }
    }
}

# ---------------- install ----------------
function Install-WingetApp {
    param([string]$WingetId, [string]$DisplayName, [switch]$DryRun)
    if ($DryRun) { Write-Log "[DRY RUN] would install $DisplayName ($WingetId)"; return }
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        Write-Log 'winget not found — install App Installer from the Microsoft Store first' 'WARN'
        return
    }
    Write-Log "installing $DisplayName ..."
    $p = Start-Process winget -ArgumentList @(
        'install', '--id', $WingetId, '-e',
        '--accept-source-agreements', '--accept-package-agreements'
    ) -Wait -NoNewWindow -PassThru
    if ($p.ExitCode -eq 0) { Write-Log "installed $DisplayName" }
    else { Write-Log "winget exited $($p.ExitCode) for $DisplayName" 'WARN' }
}

# ---------------- restore point ----------------
function New-WinSlimRestorePoint {
    try {
        Checkpoint-Computer -Description 'WinSlim before debloat' -RestorePointType 'MODIFY_SETTINGS' -ErrorAction Stop
        Write-Log 'restore point created'
        return $true
    } catch {
        Write-Log "could not create a restore point: $($_.Exception.Message). Check that System Restore is on." 'WARN'
        return $false
    }
}

# ---------------- GUI ----------------
$osName = 'Windows'
try { $osName = (Get-ComputerInfo -Property WindowsProductName -ErrorAction Stop).WindowsProductName } catch { }

$form = New-Object System.Windows.Forms.Form
$form.Text = 'WinSlim — Windows Debloat & Tweaks'
$form.Size = New-Object System.Drawing.Size(720, 560)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false

$topPanel = New-Object System.Windows.Forms.Panel
$topPanel.Dock = 'Top'
$topPanel.Height = 58

$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Text = "WinSlim  —  $osName"
$lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 13, [System.Drawing.FontStyle]::Bold)
$lblTitle.Location = New-Object System.Drawing.Point(12, 8)
$lblTitle.AutoSize = $true
$topPanel.Controls.Add($lblTitle)

$lblAdmin = New-Object System.Windows.Forms.Label
$lblAdmin.Location = New-Object System.Drawing.Point(12, 34)
$lblAdmin.AutoSize = $true
if ($script:IsAdmin) {
    $lblAdmin.Text = 'Running as Administrator — ready.'
    $lblAdmin.ForeColor = [System.Drawing.Color]::Green
} else {
    $lblAdmin.Text = 'NOT running as Administrator — close this and right-click > Run as Administrator.'
    $lblAdmin.ForeColor = [System.Drawing.Color]::Red
}
$topPanel.Controls.Add($lblAdmin)

$btnRestore = New-Object System.Windows.Forms.Button
$btnRestore.Text = 'Create Restore Point'
$btnRestore.Size = New-Object System.Drawing.Size(150, 30)
$btnRestore.Location = New-Object System.Drawing.Point(552, 12)
$btnRestore.Enabled = $script:IsAdmin
$topPanel.Controls.Add($btnRestore)

$tabs = New-Object System.Windows.Forms.TabControl
$tabs.Dock = 'Fill'

$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Dock = 'Bottom'
$statusLabel.Height = 22
$statusLabel.Text = 'Pick what you want, then click Run. Use Preview first if you are unsure.'

# Add edge-docked controls first, the Fill control last (WinForms rule).
$form.Controls.Add($topPanel)
$form.Controls.Add($statusLabel)
$form.Controls.Add($tabs)

function New-CheckListTab {
    param([string]$Title)
    $page = New-Object System.Windows.Forms.TabPage
    $page.Text = $Title
    $btnPanel = New-Object System.Windows.Forms.Panel
    $btnPanel.Dock = 'Bottom'
    $btnPanel.Height = 42
    $list = New-Object System.Windows.Forms.CheckedListBox
    $list.Dock = 'Fill'
    $list.CheckOnClick = $true
    # Edge-docked panel first, Fill list last (WinForms rule).
    $page.Controls.Add($btnPanel)
    $page.Controls.Add($list)
    $tabs.TabPages.Add($page)
    return @{ Page = $page; List = $list; Buttons = $btnPanel }
}

function Add-TabButton {
    param($Panel, [string]$Text, [int]$X)
    $b = New-Object System.Windows.Forms.Button
    $b.Text = $Text
    $b.Size = New-Object System.Drawing.Size(120, 30)
    $b.Location = New-Object System.Drawing.Point($X, 6)
    $Panel.Controls.Add($b)
    return $b
}

# --- Debloat tab ---
$debloatTab = New-CheckListTab 'Debloat'
$debloatList = $debloatTab.List
for ($i = 0; $i -lt $script:DebloatApps.Count; $i++) {
    $app = $script:DebloatApps[$i]
    [void]$debloatList.Items.Add("$($app.Name)  [$($app.Pattern)]", $app.Safe)
}
$btnDebloatSafe = Add-TabButton $debloatTab.Buttons 'Select Safe' 12
$btnDebloatAll = Add-TabButton $debloatTab.Buttons 'Select All' 140
$btnDebloatNone = Add-TabButton $debloatTab.Buttons 'Clear' 268
$btnDebloatPreview = Add-TabButton $debloatTab.Buttons 'Preview' 396
$btnDebloatRun = Add-TabButton $debloatTab.Buttons 'Remove Selected' 524
$btnDebloatRun.BackColor = [System.Drawing.Color]::LightCoral
$btnDebloatRun.Enabled = $script:IsAdmin

# --- Tweaks tab ---
$tweaksTab = New-CheckListTab 'Tweaks'
$tweaksList = $tweaksTab.List
for ($i = 0; $i -lt $script:Tweaks.Count; $i++) {
    $t = $script:Tweaks[$i]
    [void]$tweaksList.Items.Add($t.Name, $t.Checked)
}
$btnTweaksAll = Add-TabButton $tweaksTab.Buttons 'Select All' 12
$btnTweaksNone = Add-TabButton $tweaksTab.Buttons 'Clear' 140
$btnTweaksPreview = Add-TabButton $tweaksTab.Buttons 'Preview' 268
$btnTweaksRun = Add-TabButton $tweaksTab.Buttons 'Apply Selected' 524
$btnTweaksRun.BackColor = [System.Drawing.Color]::LightCoral
$btnTweaksRun.Enabled = $script:IsAdmin

# --- Install tab ---
$installTab = New-CheckListTab 'Install'
$installList = $installTab.List
for ($i = 0; $i -lt $script:InstallApps.Count; $i++) {
    $a = $script:InstallApps[$i]
    [void]$installList.Items.Add("$($a.Name)  [$($a.WingetId)]", $a.Checked)
}
$btnInstallAll = Add-TabButton $installTab.Buttons 'Select All' 12
$btnInstallNone = Add-TabButton $installTab.Buttons 'Clear' 140
$btnInstallPreview = Add-TabButton $installTab.Buttons 'Preview' 268
$btnInstallRun = Add-TabButton $installTab.Buttons 'Install Selected' 524
$btnInstallRun.BackColor = [System.Drawing.Color]::LightGreen
$btnInstallRun.Enabled = $script:IsAdmin

# --- Log tab ---
$logPage = New-Object System.Windows.Forms.TabPage
$logPage.Text = 'Log'
$logBox = New-Object System.Windows.Forms.TextBox
$logBox.Multiline = $true
$logBox.ReadOnly = $true
$logBox.ScrollBars = 'Vertical'
$logBox.Dock = 'Fill'
$logBox.Font = New-Object System.Drawing.Font('Consolas', 9)
$logPage.Controls.Add($logBox)
$tabs.TabPages.Add($logPage)
$script:LogBox = $logBox

Write-Log "WinSlim started on $osName (admin: $($script:IsAdmin))"
Write-Log "log file: $($script:LogFile)"

# ---------------- wiring ----------------
function Set-CheckedAll {
    param($List, [bool]$Value)
    for ($i = 0; $i -lt $List.Items.Count; $i++) { $List.SetItemChecked($i, $Value) }
}

$btnRestore.Add_Click({
    $statusLabel.Text = 'Creating restore point...'
    $form.Refresh()
    if (New-WinSlimRestorePoint) { $statusLabel.Text = 'Restore point created.' }
    else { $statusLabel.Text = 'Restore point failed — see Log. System Restore may be off.' }
})

$btnDebloatSafe.Add_Click({
    for ($i = 0; $i -lt $debloatList.Items.Count; $i++) {
        $debloatList.SetItemChecked($i, $script:DebloatApps[$i].Safe)
    }
})
$btnDebloatAll.Add_Click({ Set-CheckedAll $debloatList $true })
$btnDebloatNone.Add_Click({ Set-CheckedAll $debloatList $false })
$btnDebloatPreview.Add_Click({
    $tabs.SelectedTab = $logPage
    foreach ($idx in $debloatList.CheckedIndices) {
        $app = $script:DebloatApps[$idx]
        Remove-BloatwareApp -Pattern $app.Pattern -DisplayName $app.Name -DryRun
    }
    Write-Log 'preview done — nothing was removed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$btnDebloatRun.Add_Click({
    $tabs.SelectedTab = $logPage
    $n = 0
    foreach ($idx in $debloatList.CheckedIndices) {
        $app = $script:DebloatApps[$idx]
        try { Remove-BloatwareApp -Pattern $app.Pattern -DisplayName $app.Name }
        catch { Write-Log "failed to remove $($app.Name): $($_.Exception.Message)" 'WARN' }
        $n++
        $statusLabel.Text = "Removed $n app(s)..."
        $form.Refresh()
    }
    Write-Log "debloat done ($n selected)"
    $statusLabel.Text = "Done — $n app(s) processed. See the Log tab."
})

$btnTweaksAll.Add_Click({ Set-CheckedAll $tweaksList $true })
$btnTweaksNone.Add_Click({ Set-CheckedAll $tweaksList $false })
$btnTweaksPreview.Add_Click({
    $tabs.SelectedTab = $logPage
    foreach ($idx in $tweaksList.CheckedIndices) {
        Apply-Tweak -Id $script:Tweaks[$idx].Id -DryRun
    }
    Write-Log 'preview done — nothing was changed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$btnTweaksRun.Add_Click({
    $tabs.SelectedTab = $logPage
    $n = 0
    foreach ($idx in $tweaksList.CheckedIndices) {
        $tweakId = $script:Tweaks[$idx].Id
        try { Apply-Tweak -Id $tweakId }
        catch { Write-Log "failed to apply tweak $tweakId - $($_.Exception.Message)" 'WARN' }
        $n++
        $statusLabel.Text = "Applied $n tweak(s)..."
        $form.Refresh()
    }
    Write-Log "tweaks done ($n selected)"
    $statusLabel.Text = "Done — $n tweak(s) applied. Some changes need a restart."
})

$btnInstallAll.Add_Click({ Set-CheckedAll $installList $true })
$btnInstallNone.Add_Click({ Set-CheckedAll $installList $false })
$btnInstallPreview.Add_Click({
    $tabs.SelectedTab = $logPage
    foreach ($idx in $installList.CheckedIndices) {
        $a = $script:InstallApps[$idx]
        Install-WingetApp -WingetId $a.WingetId -DisplayName $a.Name -DryRun
    }
    Write-Log 'preview done — nothing was installed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$btnInstallRun.Add_Click({
    $tabs.SelectedTab = $logPage
    $n = 0
    foreach ($idx in $installList.CheckedIndices) {
        $a = $script:InstallApps[$idx]
        try { Install-WingetApp -WingetId $a.WingetId -DisplayName $a.Name }
        catch { Write-Log "failed to install $($a.Name): $($_.Exception.Message)" 'WARN' }
        $n++
        $statusLabel.Text = "Installed $n app(s)..."
        $form.Refresh()
    }
    Write-Log "install done ($n selected)"
    $statusLabel.Text = "Done — $n app(s) processed. See the Log tab."
})

[void]$form.ShowDialog()
Write-Log 'WinSlim closed'

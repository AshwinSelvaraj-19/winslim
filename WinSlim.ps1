<#
.SYNOPSIS
    WinSlim — a Windows 10 / 11 debloat & tweaks utility.
    v3.1 (2026-12-05) — fixes for conflicting timeouts, slow registry scans,
    Copy/Move default value, OneDrive path, -AllUsers removal, exit-code
    checks, and clean-temp deleting its own log; plus cached Appx lookups
    and 3 new opt-in advanced tweaks.
    v3.2 (2026-12-05) — new Performance page: live CPU / RAM / GPU / Disk
    graphs (1s, last 60s, only while the page is open) plus Before / After
    snapshots with a real difference table. No chart library, no
    background service — drawn with the built-in WPF Canvas.
    v3.3 (2026-12-05) — new Game Boost page: PreGame / QuickBoost /
    Restore. Picks game apps to set High priority + CPU affinity
    (cores 2+, leaving core 0-1 for Windows / Discord / audio),
    suspends (not kills) chosen background apps, trims working sets
    and clears standby memory before the game. Discord, the game
    itself and system processes are never suspended. No resident
    service, no Realtime priority, everything is restored.
    v3.4 (2026-12-05) — new Extreme Debloat page, one group at a time:
    Startup manager (disable Spotify / Discord / Steam / Epic / Teams
    / OneDrive / Adobe at login, via Run keys + StartupApproved),
    extra services (Remote Registry, Retail Demo, Downloaded Maps
    Manager — all OFF by default, test-first), Storage cleanup
    (temp, Recycle Bin, Storage Sense on) and an Advanced Review
    that only lists third-party scheduled tasks and optional
    features — it never deletes them. Plus OneNote in Debloat.
    Never touches Defender, Firewall, Windows Update, audio, or
    the page file. Written for Windows 11 — the Windows 10 ESU
    note in the source checklist does not apply here.
    v4 (2026-12-05) — Undo: every change is backed up first (original
    registry values, service states, DNS, power plan, HPET) and can be
    restored from Home → Undo Last Changes.
    v5 (2026-12-05) — Discord tab: trims Discord's RAM use (Hardware
    Acceleration off, cache clear, no autostart) with a live RAM reading
    and a Restart button. Settings are backed up, so Undo restores them.
    v6 (2026-12-05) — FINAL single PR: merges v3.2 Performance,
    v3.3 Game Boost and v3.4 Extreme Debloat on top of v4 Undo and
    v5 Discord. Replaces PR #2, #3 and #4, which are closed. All
    features in one file: Performance graphs + Before/After, Game
    Boost PreGame/QuickBoost/Restore, Extreme Debloat startup /
    services / storage / review, plus Undo backup and the Discord
    RAM saver tab. No feature from v4/v5 was removed.
    v6.1 (2026-12-05) — loading splash: a big WIN banner in the
    console while the window loads. This also restores the v6 pages,
    which a bad v5.2 push briefly overwrote on main (fixed same day).
    v7 (2026-12-05) — privacy fold-in (57 new Privacy tweaks: app
    permissions, lock screen, search, sync, Edge), Updates profiles
    tab (Recommended / Windows Default / Disable Updates), and the
    Install catalog grown from 12 to 31 apps in categories.
    v7.1 (2026-12-05) — crash fix: the Updates status check and the
    Undo service backup read a service property that does not exist
    (StartType, not StartupType), so the window never opened on a
    real PC. Both reads fixed; regression-tested with a mocked
    service object under StrictMode.
    (Merged build — also includes upstream v6.1 splash, v7 privacy fold-in + Updates profiles + Install catalog, and the v7.1 crash fix.)
    v7 (2026-12-05) — Hardware Monitor, Game Profiles and Auto
    Boost. Hardware: GPU temp + VRAM via nvidia-smi (no download,
    N/A if no NVIDIA GPU), CPU temp via thermal zone (N/A if the
    sensor is not exposed), SSD health + wear via Storage
    Reliability Counter, battery wear from design vs full charge.
    v8 (2026-12-05) — restores the upstream v5.1 Discord checklist
    line that v6/v7 had lost (notifications, activity sharing,
    Developer Mode, HWA test-both note); new Health Check page
    (GPU driver, Windows Update, SSD free space + TRIM, Game Mode,
    HAGS, power plan, page file, RAM free, disk health — green /
    red, one button); Undo for Extreme Startup — Run keys and
    StartupApproved values are backed up with Backup-RegValue
    before they are removed, and Save-WinSlimBackup is called, so
    Home → Undo Last Changes puts them back.
    v10.0 Final (2026-12-06) — the finalised build. Real-Time Boost:
    while your game runs, WinSlim re-applies High priority every 2s,
    clears standby memory on a timer (default 5 min) and keeps browsers
    suspended, then restores everything when the game exits. Plus a
    bug sweep (Game Mode value name, Restore not restoring affinity,
    Discord autostart crash, empty settings.json, PreGame power plan
    with no backup, and more) and a startup optimisation pass
    (pages build on first open, cached affinity, Appx cache released).
    Nothing removed from v9. No new scheduled tasks, no resident
    service, still no Defender / Update / Firewall changes.
    v10.1 Merged (2026-12-06) — 3-way merge of upstream v7.1 and v10 Final.
    Keeps every v10 feature and fix, plus upstream's Updates profiles,
    57 privacy tweaks, 31-app Install catalog, loading splash and the
    v7.1 crash fix. No feature from either side was removed; where both
    sides defined the same Performance / Game Boost / Extreme function,
    the v10 (fixed) copy is kept.
    v10.2 (2026-12-06) — the 57 O&O-style Privacy settings moved out of
    the Tweaks tab into their own Privacy tab (sidebar, after Tweaks),
    grouped by area (app permissions, Windows, sync, Edge). Same Ids,
    same registry keys, same defaults — a move only, nothing new.
    Tweaks is back to 71 entries; Privacy has 57. Built on v10.1 Merged.
    v10.3 (2026-12-06) — tab switching was slow on first open AND on
    every revisit: each big list laid out all its rows on every switch
    (71 Tweaks rows = ~500 visuals). Lists are now grouped under
    collapsible Expanders (Tweaks 13 groups, Privacy 4, Install 8),
    first group open, rest collapsed — collapsed content is skipped
    by WPF layout. Rows still built once, toggles arrays unchanged.
    v10.4 (2026-12-06) — bigger WIN splash (double size, so it reads
    clearly on a fullscreen console; normal size under 70 columns so
    it never wraps) and a crash trap: an exception inside the window
    now writes its full message, inner error and script stack trace
    to the log file instead of vanishing with a one-line console error.
    v10.5 (2026-12-06) — the trap caught the v10.4 crash: a 'Count'
    property error on a timer tick (13:47:47, right after the After
    snapshot, PerfTimer running). The 1s/2s ticks (Performance,
    Hardware, Real-Time Boost, Auto Boost) are now wrapped so one bad
    sample logs its exact line and retries instead of killing the
    tool, and the trap also records the error's line number. Plus
    three real bugs from her 13:38 run's log: net-throttle wrote
    [uint32]4294967295 which the DWord kind cannot convert (now -1,
    same 0xFFFFFFFF bits); win10-faster's Copy/Move To used
    Set-ItemProperty -Name '' which binding rejects (now the .NET
    API, where an empty name means the default value); widgets-off's
    TaskbarDa write was refused by the provider (Set-RegValue now
    retries once via .NET on UnauthorizedAccessException).
    v10.6 (2026-12-06) — Game Boost click crashed: PowerShell unrolls
    a function's returned array, so Find-InstalledGames finding 0
    games came back as $null and .Count on $null killed the tool
    before the "not detected" placeholder could show. Build-GameBoost-
    Lists now forces a real array with @(), and Get-RTBoostGameNames
    returns its array with a leading comma, so Start Real-Time Boost
    and Preview no longer crash with no game checked either.
    v9 (2026-12-05) — make it feel like a real optimiser. Home
    is now a dashboard: live Free RAM / CPU / processes / C: free
    space, refreshed when you open Home. One-Click Optimise runs
    only the safe high-impact steps in order — Ultimate power
    plan (High Performance fallback), Game Mode + HAGS on, clear
    standby memory, trim working sets, clean temp, flush DNS,
    empty Recycle Bin, boost HD-Player if it is running — with a
    progress bar, a step label, and a Before → After result
    (free RAM, CPU, processes, disk free, time taken) so the
    difference is a number, not a feeling. No Defender / Update /
    Firewall change, no service disabled, no file deleted except
    temp / Recycle Bin, and the power plan + Game Mode + HAGS
    changes are backed up for Undo.
    Game Profiles: auto-detects Steam (appmanifest), Epic
    (manifest .item) and MSI / BlueStacks (HD-Player), saves the
    chosen game to game-profiles.json, Boost Selected Game sets
    High + affinity for that game only. Auto Boost: a 2s timer
    that boosts a Boost-list game as soon as it starts and logs
    it — only while WinSlim is open, no resident service, Stop
    Auto Boost or Restore ends it.
.DESCRIPTION
    A single-file PowerShell tool with a simple GUI. Pick what you want,
    click Run, and it does it — with a log of everything.

    Tabs:
      Debloat — remove preinstalled bloatware apps (safe list pre-checked)
      Tweaks  — disable telemetry, ads, background apps, and more
      Privacy — app permissions, Windows, sync & Edge (O&O-style)
      Install — install common apps with winget
      Discord — trim Discord's RAM use (HWA off, cache clear, no autostart)
      Updates — Windows Update profiles (Recommended / Default / Disable)
      Performance — live CPU / RAM / GPU / Disk graphs + Before/After
      Game Boost — PreGame / QuickBoost / Restore for smoother games
      Extreme Debloat — startup, services, storage, review, one group at a time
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

# ---------------- loading splash (console) ----------------
function Show-WinSlimSplash {
    Clear-Host
    $banner = @(
        'W       W     III     N       N',
        'W       W      I      NN      N',
        'W       W      I      N N     N',
        'W   W   W      I      N  N    N',
        'W  W W  W      I      N   N   N',
        'W W   W W      I      N    N  N',
        ' W     W     III     N     N N'
    )
    # v10.4: the WIN was tiny on a fullscreen console. Print it double
    # size — every character doubled, every line twice — so it reads
    # clearly. Falls back to the normal size on a narrow console (under
    # 70 columns) so it never wraps.
    $wideEnough = $true
    try { $wideEnough = $Host.UI.RawUI.BufferSize.Width -ge 70 } catch { }
    if ($wideEnough) {
        foreach ($line in $banner) {
            $wide = -join ($line.ToCharArray() | ForEach-Object { "$_$_" })
            Write-Host $wide -ForegroundColor Magenta
            Write-Host $wide -ForegroundColor Magenta
        }
    } else {
        foreach ($line in $banner) { Write-Host $line -ForegroundColor Magenta }
    }
    Write-Host '====WinSlim====' -ForegroundColor Magenta
    Write-Host '====Windows Debloat & Tweaks====' -ForegroundColor Magenta
    Write-Host ("WinSlim v10.6 on PowerShell {0} — starting the interface..." -f $PSVersionTable.PSVersion) -ForegroundColor Gray
}
Show-WinSlimSplash

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase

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
    # v10: if the log folder was deleted mid-run, Add-Content throws and
    # (ErrorActionPreference is Stop) would kill the whole tool. Recreate
    # it, and never let logging itself crash WinSlim.
    if (-not (Test-Path $script:LogDir)) { New-Item -ItemType Directory -Path $script:LogDir -Force | Out-Null }
    try { Add-Content -Path $script:LogFile -Value $line } catch { }
    if ($null -ne $script:LogBox) {
        $script:LogBox.AppendText("$line`r`n")
        $script:LogBox.ScrollToEnd()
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
    @{ Name = 'OneNote';                 Pattern = 'Microsoft.Office.OneNote';         Safe = $false }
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
    # --- Optimizer-inspired additions (2026-12-05) ---
    @{ Id = 'perf-ui';               Name = 'Performance: Faster UI response (kill hung apps fast, instant menus, no Aero Shake)'; Checked = $true }
    @{ Id = 'anim-off';              Name = 'Visual: Disable window animations';                          Checked = $true }
    @{ Id = 'visual-best';           Name = 'Visual: Best performance effects (no shadows or transparency)'; Checked = $false }
    @{ Id = 'transparency-off';      Name = 'Visual: Disable transparency effects';                      Checked = $false }
    @{ Id = 'power-highperf';        Name = 'Power: High performance power plan';                        Checked = $false }
    @{ Id = 'fast-startup-off';      Name = 'Power: Disable fast startup';                               Checked = $false }
    @{ Id = 'hpet-off';              Name = 'FPS: Disable HPET timer (lower latency, needs restart)';     Checked = $false }
    @{ Id = 'game-mode';             Name = 'Gaming: Enable Game Mode + hardware GPU scheduling';        Checked = $true }
    @{ Id = 'bing-search-off';       Name = 'Privacy: Disable web search in Start (Bing)';               Checked = $true }
    @{ Id = 'widgets-off';           Name = 'Privacy: Disable Widgets (taskbar)';                         Checked = $true }
    @{ Id = 'copilot-off';           Name = 'Privacy: Disable Copilot AI';                               Checked = $true }
    @{ Id = 'recall-off';            Name = 'Privacy: Disable Recall AI snapshots (Windows 11)';         Checked = $true }
    @{ Id = 'typing-data-off';       Name = 'Privacy: Disable typing data collection';                   Checked = $true }
    @{ Id = 'feedback-off';          Name = 'Privacy: Disable Windows feedback notifications';           Checked = $true }
    @{ Id = 'shared-exp-off';        Name = 'Privacy: Disable shared experiences / Nearby sharing';       Checked = $true }
    @{ Id = 'clipboard-off';         Name = 'Privacy: Disable clipboard history';                         Checked = $false }
    @{ Id = 'biometrics-off';        Name = 'Privacy: Disable biometrics (Windows Hello face/fingerprint)'; Checked = $false }
    @{ Id = 'office-telemetry-off';  Name = 'Privacy: Disable Office telemetry';                          Checked = $false }
    @{ Id = 'browser-telemetry-off'; Name = 'Privacy: Disable browser telemetry (Firefox, Chrome, Edge)'; Checked = $false }
    @{ Id = 'defender-telemetry-off'; Name = 'Privacy: Disable Defender telemetry (reduces cloud protection)'; Checked = $false }
    @{ Id = 'telemetry-tasks-off';   Name = 'Privacy: Disable telemetry scheduled tasks';                 Checked = $true }
    @{ Id = 'smartscreen-off';       Name = 'Privacy: Disable SmartScreen (lowers download protection)';  Checked = $false }
    @{ Id = 'wifi-sense-off';        Name = 'Network: Disable Wi-Fi Sense';                               Checked = $true }
    @{ Id = 'teredo-off';            Name = 'Network: Disable Teredo (may affect some multiplayer)';      Checked = $false }
    @{ Id = 'dns-cloudflare';        Name = 'Network: Set DNS to Cloudflare (1.1.1.1)';                  Checked = $false }
    @{ Id = 'auto-update-off';       Name = 'Updates: Disable automatic Windows updates (update manually)'; Checked = $false }
    @{ Id = 'drivers-update-off';    Name = 'Updates: Exclude drivers from Windows Update';               Checked = $false }
    @{ Id = 'store-updates-off';     Name = 'Updates: Disable Microsoft Store auto-updates';              Checked = $false }
    @{ Id = 'utc-time';              Name = 'System: Use UTC time (helps dual-boot with Linux)';          Checked = $false }
    @{ Id = 'taskbar-search-hide';   Name = 'Taskbar: Hide the search box';                               Checked = $false }
    @{ Id = 'svc-diagtrack';         Name = 'Services: Disable telemetry service (DiagTrack)';             Checked = $true }
    @{ Id = 'svc-dmwappush';         Name = 'Services: Disable telemetry service (dmwappushservice)';      Checked = $true }
    @{ Id = 'svc-sysmain';           Name = 'Services: Disable SysMain (Superfetch)';                     Checked = $false }
    @{ Id = 'svc-wsearch';           Name = 'Services: Disable Windows Search indexing';                  Checked = $false }
    @{ Id = 'svc-spooler';           Name = 'Services: Disable Print Spooler (only if you never print)';  Checked = $false }
    @{ Id = 'svc-fax';               Name = 'Services: Disable Fax service';                              Checked = $false }
    @{ Id = 'svc-xbox';              Name = 'Services: Disable Xbox Live services';                       Checked = $false }
    @{ Id = 'svc-bluetooth';         Name = 'Services: Disable Bluetooth service';                        Checked = $false }
    @{ Id = 'svc-nvidia-telemetry';  Name = 'Services: Disable NVIDIA telemetry service';                 Checked = $false }
    @{ Id = 'clean-temp';            Name = 'Cleanup: Delete temporary files';                            Checked = $false }
    @{ Id = 'clean-update-cache';    Name = 'Cleanup: Clear Windows Update download cache';               Checked = $false }
    @{ Id = 'clean-recycle';         Name = 'Cleanup: Empty Recycle Bin';                                 Checked = $false }
    @{ Id = 'flush-dns';             Name = 'Cleanup: Flush DNS cache';                                   Checked = $false }
    # --- Advanced opt-in additions (v3.1, all OFF by default) ---
    @{ Id = 'startup-delay';         Name = 'System: Disable 10s startup delay for desktop apps';          Checked = $false }
    @{ Id = 'power-throttling-off';  Name = 'Power: Disable Power Throttling (full speed for background apps)'; Checked = $false }
    @{ Id = 'nagle-off';             Name = 'Network: Disable Nagle algorithm for lower gaming latency';     Checked = $false }
)

# ---------------- data: privacy (O&O-style) ----------------
# Moved out of $script:Tweaks in v10.2 — same Ids, same defaults, same
# behaviour; they just live in their own Privacy tab now.
$script:PrivacyTweaks = @(
    # --- Privacy fold-in (v7) — app permissions: one toggle per permission ---
    @{ Id = 'app-camera-off';       Name = 'Disable app access to camera';                    Checked = $false }
    @{ Id = 'app-mic-off';          Name = 'Disable app access to microphone';                Checked = $false }
    @{ Id = 'app-contacts-off';     Name = 'Disable app access to contacts';                  Checked = $false }
    @{ Id = 'app-calendar-off';     Name = 'Disable app access to calendar';                  Checked = $false }
    @{ Id = 'app-phonecalls-off';   Name = 'Disable app access to phone calls';               Checked = $false }
    @{ Id = 'app-callhistory-off';  Name = 'Disable app access to call history';              Checked = $false }
    @{ Id = 'app-email-off';        Name = 'Disable app access to email';                      Checked = $false }
    @{ Id = 'app-tasks-off';        Name = 'Disable app access to tasks';                      Checked = $false }
    @{ Id = 'app-messages-off';     Name = 'Disable app access to messages';                  Checked = $false }
    @{ Id = 'app-notif-access-off'; Name = 'Disable app access to notifications';             Checked = $false }
    @{ Id = 'app-accountinfo-off';  Name = 'Disable app access to account info';              Checked = $false }
    @{ Id = 'app-diagnostics-off';  Name = 'Disable app access to diagnostics info';          Checked = $false }
    @{ Id = 'app-documents-off';    Name = 'Disable app access to documents';                 Checked = $false }
    @{ Id = 'app-images-off';       Name = 'Disable app access to pictures';                  Checked = $false }
    @{ Id = 'app-videos-off';       Name = 'Disable app access to videos';                    Checked = $false }
    @{ Id = 'app-motion-off';       Name = 'Disable app access to motion data';               Checked = $false }
    @{ Id = 'app-radios-off';       Name = 'Disable app access to radios (Wi-Fi/Bluetooth)';  Checked = $false }
    # --- Privacy fold-in (v7) — Windows lock screen, search, tips, sync ---
    @{ Id = 'spotlight-off';        Name = 'Disable Windows Spotlight & lock screen fun facts';  Checked = $true  }
    @{ Id = 'lockscreen-notif-off'; Name = 'Disable notifications on lock screen';               Checked = $true  }
    @{ Id = 'cloud-search-off';     Name = 'Disable cloud content search (Microsoft + work/school accounts)'; Checked = $true }
    @{ Id = 'search-history-off';   Name = 'Disable device search history';                      Checked = $true  }
    @{ Id = 'meetnow-off';          Name = 'Disable Meet Now icon in taskbar (Windows 10)';      Checked = $true  }
    @{ Id = 'people-off';           Name = 'Disable People icon in taskbar (Windows 10)';        Checked = $true  }
    @{ Id = 'tips-off';             Name = 'Disable tips, tricks & suggestions (Start, Settings, setup)'; Checked = $true }
    @{ Id = 'toast-off';            Name = 'Disable app notifications (banners)';                Checked = $false }
    @{ Id = 'text-suggest-off';     Name = 'Disable text suggestions on software keyboard';      Checked = $false }
    @{ Id = 'lang-list-off';        Name = 'Stop websites accessing your language list';         Checked = $false }
    @{ Id = 'wmp-diag-off';         Name = 'Disable Windows Media Player diagnostics';           Checked = $true  }
    @{ Id = 'trackprogs-off';       Name = 'Stop Windows tracking app launches';                 Checked = $true  }
    @{ Id = 'delivery-opt-off';     Name = 'Disable Delivery Optimization (no P2P update sharing)'; Checked = $true }
    @{ Id = 'voice-lock-off';       Name = 'Disable voice activation above lock screen';         Checked = $false }
    @{ Id = 'store-search-off';     Name = 'Disable Store & web suggestions in Start search';    Checked = $true  }
    # --- Privacy fold-in (v7) — sync ---
    @{ Id = 'sync-off';             Name = 'Disable sync of all settings';                       Checked = $true  }
    @{ Id = 'sync-design-off';      Name = 'Disable sync of design (theme) settings';            Checked = $true  }
    @{ Id = 'sync-browser-off';     Name = 'Disable sync of browser settings';                   Checked = $true  }
    @{ Id = 'sync-credentials-off'; Name = 'Disable sync of credentials (passwords)';            Checked = $true  }
    @{ Id = 'sync-language-off';    Name = 'Disable sync of language settings';                  Checked = $true  }
    # --- Privacy fold-in (v7) — Edge ---
    @{ Id = 'edge-tracking-off';       Name = 'Edge: Strict tracking prevention (may break parts of some sites)'; Checked = $false }
    @{ Id = 'edge-prediction-off';     Name = 'Edge: Disable page prediction (preload)';                    Checked = $true  }
    @{ Id = 'edge-search-suggest-off'; Name = 'Edge: Disable search & website suggestions';                Checked = $true  }
    @{ Id = 'edge-autofill-address-off'; Name = 'Edge: Disable address autofill (form suggestions)';       Checked = $true  }
    @{ Id = 'edge-autofill-cc-off';    Name = 'Edge: Disable credit-card autofill';                        Checked = $true  }
    @{ Id = 'edge-shopping-off';       Name = 'Edge: Disable shopping assistant';                          Checked = $true  }
    @{ Id = 'edge-bar-off';            Name = 'Edge: Disable Edge bar';                                     Checked = $true  }
    @{ Id = 'edge-sidebar-off';        Name = 'Edge: Disable Sidebar';                                     Checked = $true  }
    @{ Id = 'edge-feedback-off';       Name = 'Edge: Disable user feedback in toolbar';                    Checked = $true  }
    @{ Id = 'edge-firstrun-off';       Name = 'Edge: Hide first-run experience & splash screen';            Checked = $true  }
    @{ Id = 'edge-spotlight-off';      Name = 'Edge: Disable spotlight experiences & recommendations';       Checked = $true  }
    @{ Id = 'edge-ntp-content-off';    Name = 'Edge: Disable content on new tab page';                      Checked = $true  }
    @{ Id = 'edge-ntp-bingchat-off';   Name = 'Edge: Disable Bing Chat on new tab page';                    Checked = $true  }
    @{ Id = 'edge-ai-themes-off';      Name = 'Edge: Disable AI-generated themes';                          Checked = $true  }
    @{ Id = 'edge-ai-apis-off';        Name = 'Edge: Disable built-in AI APIs for websites';                Checked = $true  }
    @{ Id = 'edge-compose-off';        Name = 'Edge: Disable inline Compose';                               Checked = $true  }
    @{ Id = 'edge-copilot-context-off'; Name = 'Edge: Disable Copilot access to page context';              Checked = $true  }
    @{ Id = 'edge-spellcheck-off';     Name = 'Edge: Disable enhanced spell checking (cloud Editor)';        Checked = $true  }
    @{ Id = 'edge-signin-off';         Name = 'Edge: Disable automatic sign-in from web to browser';         Checked = $true  }
    @{ Id = 'edge-defaultbrowser-off'; Name = 'Edge: Disable prompts to make Edge the default browser';     Checked = $true  }
)

# ---------------- data: apps to install (winget) ----------------
$script:InstallApps = @(
    # --- Browsers ---
    @{ Name = 'Google Chrome';    WingetId = 'Google.Chrome';               Category = 'Browsers';       Checked = $false }
    @{ Name = 'Mozilla Firefox';  WingetId = 'Mozilla.Firefox';             Category = 'Browsers';       Checked = $false }
    @{ Name = 'Brave';            WingetId = 'Brave.Brave';                 Category = 'Browsers';       Checked = $false }

    # --- Communications ---
    @{ Name = 'Discord';          WingetId = 'Discord.Discord';             Category = 'Communications'; Checked = $false }
    @{ Name = 'Zoom';             WingetId = 'Zoom.Zoom';                   Category = 'Communications'; Checked = $false }
    @{ Name = 'Slack';            WingetId = 'SlackTechnologies.Slack';     Category = 'Communications'; Checked = $false }

    # --- Development ---
    @{ Name = 'VS Code';          WingetId = 'Microsoft.VisualStudioCode';  Category = 'Development';    Checked = $true  }
    @{ Name = 'Git';              WingetId = 'Git.Git';                     Category = 'Development';    Checked = $true  }
    @{ Name = 'Python 3.12';      WingetId = 'Python.Python.3.12';          Category = 'Development';    Checked = $false }
    @{ Name = 'Notepad++';        WingetId = 'Notepad++.Notepad++';         Category = 'Development';    Checked = $false }
    @{ Name = 'Docker Desktop';   WingetId = 'Docker.DockerDesktop';        Category = 'Development';    Checked = $false }
    @{ Name = 'Postman';          WingetId = 'Postman.Postman';             Category = 'Development';    Checked = $false }

    # --- Document ---
    @{ Name = 'LibreOffice';      WingetId = 'TheDocumentFoundation.LibreOffice'; Category = 'Document'; Checked = $false }

    # --- Games ---
    @{ Name = 'Steam';            WingetId = 'Valve.Steam';                 Category = 'Games';          Checked = $false }

    # --- Microsoft Tools ---
    @{ Name = 'Windows Terminal'; WingetId = 'Microsoft.WindowsTerminal';   Category = 'Microsoft Tools'; Checked = $true  }
    @{ Name = 'PowerToys';        WingetId = 'Microsoft.PowerToys';         Category = 'Microsoft Tools'; Checked = $false }

    # --- Multimedia Tools ---
    @{ Name = 'VLC';              WingetId = 'VideoLAN.VLC';                Category = 'Multimedia Tools'; Checked = $false }
    @{ Name = 'OBS Studio';       WingetId = 'OBSProject.OBSStudio';        Category = 'Multimedia Tools'; Checked = $false }
    @{ Name = 'Spotify';          WingetId = 'Spotify.Spotify';             Category = 'Multimedia Tools'; Checked = $false }
    @{ Name = 'Audacity';         WingetId = 'Audacity.Audacity';           Category = 'Multimedia Tools'; Checked = $false }
    @{ Name = 'HandBrake';        WingetId = 'HandBrake.HandBrake';         Category = 'Multimedia Tools'; Checked = $false }

    # --- Utilities ---
    @{ Name = '7-Zip';            WingetId = '7zip.7zip';                   Category = 'Utilities';      Checked = $true  }
    @{ Name = 'qBittorrent';      WingetId = 'qBittorrent.qBittorrent';     Category = 'Utilities';      Checked = $false }
    @{ Name = 'Everything';       WingetId = 'voidtools.Everything';        Category = 'Utilities';      Checked = $false }
    @{ Name = 'Bitwarden';        WingetId = 'Bitwarden.Bitwarden';         Category = 'Utilities';      Checked = $false }
    @{ Name = 'AnyDesk';          WingetId = 'AnyDeskSoftwareGmbH.AnyDesk'; Category = 'Utilities';      Checked = $false }
    @{ Name = 'F.lux';            WingetId = 'flux.flux';                   Category = 'Utilities';      Checked = $false }
    @{ Name = 'Google Drive';     WingetId = 'Google.GoogleDrive';          Category = 'Utilities';      Checked = $false }
    @{ Name = 'Dropbox';          WingetId = 'Dropbox.Dropbox';             Category = 'Utilities';      Checked = $false }
    @{ Name = 'KeePassXC';        WingetId = 'KeePassXCTeam.KeePassXC';     Category = 'Utilities';      Checked = $false }
    @{ Name = 'CrystalDiskInfo (Kurei Kei Edition)'; WingetId = 'CrystalDewWorld.CrystalDiskInfo.KureiKeiEdition'; Category = 'Utilities'; Checked = $false }
)

# ---------------- helpers ----------------
# ---------------- undo backup ----------------
# Before WinSlim changes anything, it records the original value here.
# Undo restores from this backup. Backups live next to the log file.
$script:BackupItems = @()    # registry: @{ Key; Path; Name; Existed; Type; Value }
$script:BackupServices = @() # services: @{ Name; StartupType; Status }
$script:BackupApps = @()     # removed apps: @{ DisplayName; Pattern }
$script:BackupMisc = @()     # other: @{ Kind; ... } (power plan, DNS, HPET, ...)
$script:LastBackupFile = $null

function Backup-RegValue {
    param([string]$Path, [string]$Name)
    $key = "$Path|$Name"
    if ($script:BackupItems | Where-Object { $_.Key -eq $key }) { return }
    $entry = @{ Kind = 'Reg'; Key = $key; Path = $Path; Name = $Name; Existed = $false; Type = $null; Value = $null }
    try {
        if (Test-Path $Path) {
            $prop = Get-ItemProperty -Path $Path -Name $Name -ErrorAction Stop
            $entry.Existed = $true
            $entry.Value = $prop.$Name
            $entry.Type = "$((Get-Item -Path $Path).GetValueKind($Name))"
        }
    } catch {
        Write-Log "could not read original value of $Path\$Name (undo for it will be skipped)" 'WARN'
    }
    $script:BackupItems += $entry
}

function Backup-RegDefaultValue {
    # The (Default) value of a key: read it through the key itself, since
    # Get-ItemProperty -Name '(Default)' is unreliable.
    param([string]$Path)
    $key = "$Path|(Default)"
    if ($script:BackupItems | Where-Object { $_.Key -eq $key }) { return }
    $entry = @{ Kind = 'Reg'; Key = $key; Path = $Path; Name = '(Default)'; Existed = $false; Type = 'String'; Value = $null }
    try {
        $rk = Get-Item -Path $Path -ErrorAction Stop
        $v = $rk.GetValue('')
        if ($null -ne $v) { $entry.Existed = $true; $entry.Value = "$v" }
    } catch {
        Write-Log "could not read original default value of $Path (undo for it will be skipped)" 'WARN'
    }
    $script:BackupItems += $entry
}

function Backup-ServiceState {
    param([string]$Name)
    if ($script:BackupServices | Where-Object { $_.Name -eq $Name }) { return }
    $svc = Get-Service -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $svc) { return }
    $script:BackupServices += @{ Name = $Name; StartupType = "$($svc.StartType)"; Status = "$($svc.Status)" }
}

function Backup-RemovedApp {
    param([string]$DisplayName, [string]$Pattern)
    if (-not ($script:BackupApps | Where-Object { $_.Pattern -eq $Pattern })) {
        $script:BackupApps += @{ DisplayName = $DisplayName; Pattern = $Pattern }
    }
}

function Add-MiscBackup {
    param([hashtable]$Entry)
    # Dedupe by Kind (+ adapter for DNS). Use ContainsKey, not dot-access:
    # under StrictMode, reading a missing key as a property throws.
    $entryKey = $Entry.Kind
    if ($Entry.ContainsKey('AdapterIndex')) { $entryKey += "|$($Entry.AdapterIndex)" }
    $dup = $script:BackupMisc | Where-Object {
        $k = $_.Kind
        if ($_.ContainsKey('AdapterIndex')) { $k += "|$($_.AdapterIndex)" }
        $k -eq $entryKey
    }
    if (-not $dup) { $script:BackupMisc += $Entry }
}

function Save-WinSlimBackup {
    $total = $script:BackupItems.Count + $script:BackupServices.Count + $script:BackupApps.Count + $script:BackupMisc.Count
    if ($total -eq 0) { return $null }
    $backup = @{
        Version  = 1
        Created  = (Get-Date).ToString('o')
        Reg      = $script:BackupItems
        Services = $script:BackupServices
        Apps     = $script:BackupApps
        Misc     = $script:BackupMisc
    }
    $file = Join-Path $script:LogDir ("backup-{0:yyyyMMdd-HHmmss}.json" -f (Get-Date))
    $backup | ConvertTo-Json -Depth 5 | Set-Content -Path $file -Encoding UTF8
    $script:LastBackupFile = $file
    Write-Log "backup saved: $file ($total item(s) — use Undo to restore)"
    return $file
}

function Get-LatestBackupFile {
    Get-ChildItem -Path $script:LogDir -Filter 'backup-*.json' -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1 |
        ForEach-Object { $_.FullName }
}

function Undo-WinSlimBackup {
    param([string]$File)
    if (-not $File -or -not (Test-Path $File)) { $File = Get-LatestBackupFile }
    if (-not $File) { Write-Log 'no backup found — nothing to undo'; return $false }
    $backup = Get-Content -Path $File -Raw | ConvertFrom-Json
    Write-Log "undoing changes from backup: $File"
    $restored = 0; $skipped = 0
    foreach ($r in $backup.Reg) {
        try {
            # '(Default)' is stored under that name but written with an empty name.
            $propName = if ($r.Name -eq '(Default)') { '' } else { $r.Name }
            if (-not $r.Existed) {
                if (Test-Path $r.Path) { Remove-ItemProperty -Path $r.Path -Name $propName -ErrorAction SilentlyContinue }
                Write-Log "removed $($r.Path)\$($r.Name) (it did not exist before)"
            } else {
                if (-not (Test-Path $r.Path)) { New-Item -Path $r.Path -Force | Out-Null }
                $val = $r.Value
                switch ($r.Type) {
                    'DWord' { $val = [int]$val }
                    'QWord' { $val = [long]$val }
                    'Binary' { $val = [byte[]]$val }
                    'MultiString' { $val = [string[]]$val }
                    default { $val = [string]$val }
                }
                Set-ItemProperty -Path $r.Path -Name $propName -Value $val -Type $r.Type -Force
                Write-Log "restored $($r.Path)\$($r.Name)"
            }
            $restored++
        } catch {
            Write-Log "could not restore $($r.Path)\$($r.Name): $($_.Exception.Message)" 'WARN'; $skipped++
        }
    }
    foreach ($s in $backup.Services) {
        try {
            Set-Service -Name $s.Name -StartupType $s.StartupType -ErrorAction Stop
            if ($s.Status -eq 'Running') { Start-Service -Name $s.Name -ErrorAction SilentlyContinue }
            Write-Log "service $($s.Name) restored to $($s.StartupType)"
            $restored++
        } catch {
            Write-Log "could not restore service $($s.Name): $($_.Exception.Message)" 'WARN'; $skipped++
        }
    }
    foreach ($m in $backup.Misc) {
        try {
            switch ($m.Kind) {
                'PowerPlan' {
                    & powercfg /setactive $m.Scheme
                    if (Assert-ExitCode 'restore power plan') { Write-Log "power plan restored to $($m.Scheme)" }
                }
                'Hpet' {
                    if ($m.Value -eq 'absent') { & bcdedit /deletevalue useplatformclock }
                    else { & bcdedit /set useplatformclock $m.Value }
                    if (Assert-ExitCode 'restore HPET setting') { Write-Log 'HPET setting restored' }
                }
                'Dns' {
                    if ($m.Servers -and $m.Servers.Count -gt 0) { Set-DnsClientServerAddress -InterfaceIndex $m.AdapterIndex -ServerAddresses $m.Servers }
                    else { Set-DnsClientServerAddress -InterfaceIndex $m.AdapterIndex -ResetServerAddresses }
                    Write-Log "DNS restored on adapter $($m.AdapterIndex)"
                }
                'MemCompression' {
                    if ($m.Enabled) { Enable-MMAgent -MemoryCompression } else { Disable-MMAgent -MemoryCompression }
                    Write-Log 'memory compression setting restored'
                }
                'Teredo' {
                    & netsh interface teredo set state default
                    if (Assert-ExitCode 'reset Teredo') { Write-Log 'Teredo reset to default' }
                }
                'DiscordSettings' {
                    Copy-Item -Path $m.BackupFile -Destination $m.SettingsPath -Force
                    Write-Log 'Discord settings.json restored from backup'
                }
            }
            $restored++
        } catch {
            Write-Log "could not undo $($m.Kind): $($_.Exception.Message)" 'WARN'; $skipped++
        }
    }
    if ($backup.Apps -and $backup.Apps.Count -gt 0) {
        Write-Log 'removed apps are NOT restored automatically — reinstall these from the Microsoft Store:'
        foreach ($a in $backup.Apps) { Write-Log "  - $($a.DisplayName) ($($a.Pattern))" }
    }
    Write-Log "undo done: $restored restored, $skipped skipped. Some changes need a restart."
    return $true
}

function Set-RegValue {
    param([string]$Path, [string]$Name, [object]$Value, [string]$Type = 'DWord')
    Backup-RegValue -Path $Path -Name $Name
    if (-not (Test-Path $Path)) { New-Item -Path $Path -Force | Out-Null }
    try {
        Set-ItemProperty -Path $Path -Name $Name -Value $Value -Type $Type -Force
    } catch [System.UnauthorizedAccessException] {
        # v10.5: the registry provider sometimes cannot write a value the
        # .NET API can (different key-open flags) — her PC refused the
        # Widgets TaskbarDa write this way. Retry once via .NET; if that
        # fails too, the caller's per-tweak handler logs the WARN.
        $netPath = $Path -replace '^HKCU:\\', 'HKEY_CURRENT_USER\' -replace '^HKLM:\\', 'HKEY_LOCAL_MACHINE\' -replace '^HKCR:\\', 'HKEY_CLASSES_ROOT\'
        $kind = [Microsoft.Win32.RegistryValueKind]$Type
        $v = if ($kind -eq [Microsoft.Win32.RegistryValueKind]::DWord -and $Value -is [string]) { [int]$Value } else { $Value }
        [Microsoft.Win32.Registry]::SetValue($netPath, $Name, $v, $kind)
    }
}

function Set-RegDefaultValue {
    # Set a registry key's (Default) value. Set-ItemProperty -Name '(Default)'
    # creates a literal value named '(Default)' instead of the default value,
    # and -Name '' is rejected by its parameter binding ("Cannot bind argument
    # to parameter 'Name' because it is an empty string") — that is why the
    # Copy/Move To menu entries never landed on her PC. The .NET API takes
    # an empty name to mean the default value, so the write goes that way.
    param([string]$Path, [string]$Value)
    Backup-RegDefaultValue -Path $Path
    if (-not (Test-Path $Path)) { New-Item -Path $Path -Force | Out-Null }
    $netPath = $Path -replace '^HKCR:\\', 'HKEY_CLASSES_ROOT\' -replace '^HKCU:\\', 'HKEY_CURRENT_USER\' -replace '^HKLM:\\', 'HKEY_LOCAL_MACHINE\'
    [Microsoft.Win32.Registry]::SetValue($netPath, '', $Value, [Microsoft.Win32.RegistryValueKind]::String)
}

function Assert-ExitCode {
    # Only log on failure. $LASTEXITCODE is 0 on success for native commands.
    param([string]$Action)
    if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) {
        Write-Log "$Action failed with exit code $LASTEXITCODE" 'WARN'
        return $false
    }
    return $true
}

# Appx / provisioned package cache. The original code called
# Get-AppxPackage -AllUsers + Get-AppxProvisionedPackage -Online once per
# app (29x) — both are slow. Load them once and reuse them.
$script:AppxCache = $null
$script:ProvCache = $null
$script:AppxCacheLoaded = $false
function Get-CachedAppxPackages {
    if (-not $script:AppxCacheLoaded) {
        $script:AppxCache = @(Get-AppxPackage -AllUsers -ErrorAction SilentlyContinue)
        $script:ProvCache = @(Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue)
        $script:AppxCacheLoaded = $true
    }
}

function Set-ServiceOff {
    param([string]$Name)
    $svc = Get-Service -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $svc) { Write-Log "service $Name not present, skipped"; return }
    Backup-ServiceState -Name $Name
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
    Get-CachedAppxPackages
    $found = @($script:AppxCache | Where-Object { $_.Name -like "*$Pattern*" -or $_.PackageFullName -like "*$Pattern*" })
    $prov = @($script:ProvCache | Where-Object { $_.DisplayName -like "*$Pattern*" })
    if (-not $found -and -not $prov) {
        Write-Log "$DisplayName — not installed, skipped"
        return
    }
    if ($DryRun) {
        Write-Log "[DRY RUN] would remove $DisplayName"
        return
    }
    Backup-RemovedApp -DisplayName $DisplayName -Pattern $Pattern
    foreach ($pkg in $found) {
        try {
            # -AllUsers was removed on Windows 11; removal is per-user here,
            # provisioned removal below covers new users.
            Remove-AppxPackage -Package $pkg.PackageFullName -ErrorAction Stop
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
            $od = @(
                (Join-Path $env:SystemRoot 'System32\OneDriveSetup.exe'),
                (Join-Path $env:SystemRoot 'SysWOW64\OneDriveSetup.exe')
            ) | Where-Object { Test-Path $_ } | Select-Object -First 1
            if ($od) {
                Backup-RemovedApp -DisplayName 'OneDrive' -Pattern 'Microsoft.OneDrive'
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
            # v10.5: [uint32]4294967295 cannot convert to the DWord kind
            # (it only accepts Int32) — that is why this failed on her PC.
            # -1 stores as the same 32 bits, 0xFFFFFFFF = no throttling.
            Backup-RegValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile' 'NetworkThrottlingIndex'
            [Microsoft.Win32.Registry]::SetValue(
                'HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile',
                'NetworkThrottlingIndex',
                -1,
                [Microsoft.Win32.RegistryValueKind]::DWord)
            Write-Log 'network throttling disabled (NetworkThrottlingIndex = max)'
        }
        'win10-faster' {
            # AskVG "Run To Make Windows Faster": Copy/Move To menu + snappier timeouts
            if (-not (Test-Path 'HKCR:\')) {
                New-PSDrive -Name HKCR -PSProvider Registry -Root HKEY_CLASSES_ROOT -ErrorAction SilentlyContinue | Out-Null
            }
            Set-RegDefaultValue 'HKCR:\AllFilesystemObjects\shellex\ContextMenuHandlers\Copy To' '{C2FBB630-2971-11D1-A18C-00C04FD75D13}'
            Set-RegDefaultValue 'HKCR:\AllFilesystemObjects\shellex\ContextMenuHandlers\Move To' '{C2FBB631-2971-11D1-A18C-00C04FD75D13}'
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
            # Canonical UI timeouts, shared with win10-faster and perf-ui — do
            # not change one without the others:
            # HungAppTimeout 1000, WaitToKillAppTimeout 2000,
            # LowLevelHooksTimeout 1000, MenuShowDelay 0, AutoEndTasks 1,
            # WaitToKillServiceTimeout 2000 (HKLM only — there is no such
            # value under HKCU\Control Panel\Desktop, the old line was wrong).
            # SystemResponsiveness is owned by fps-opt (1), not set here.
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'MenuShowDelay' '0' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'WaitToKillAppTimeout' '2000' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'HungAppTimeout' '1000' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'AutoEndTasks' '1' 'String'
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'LowLevelHooksTimeout' 1000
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
                $wasOn = (Get-MMAgent -ErrorAction Stop).MemoryCompression
                Add-MiscBackup @{ Kind = 'MemCompression'; Enabled = [bool]$wasOn }
                Disable-MMAgent -MemoryCompression -ErrorAction Stop
                Write-Log 'memory compression disabled'
            } catch {
                Write-Log "could not disable memory compression: $($_.Exception.Message)" 'WARN'
            }
        }
        'iolatencycap' {
            # No -Recurse: IoLatencyCap lives on the service key itself, so
            # direct children are enough. Recursing Services was slow for
            # no benefit.
            $keys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Services' -ErrorAction SilentlyContinue |
                Where-Object { $_.Property -contains 'IoLatencyCap' }
            foreach ($k in $keys) {
                try {
                    Backup-RegValue -Path $k.PSPath -Name 'IoLatencyCap'
                    Set-ItemProperty -Path $k.PSPath -Name 'IoLatencyCap' -Value 0 -Type DWord -Force -ErrorAction Stop
                }
                catch { Write-Log "could not set IoLatencyCap on $($k.Name)" 'WARN' }
            }
            Write-Log "IoLatencyCap set to 0 on $(@($keys).Count) service key(s)"
        }
        'storport-idle' {
            # Depth 4 only: Enum\<bus>\<device>\<instance>\Device Parameters\StorPort.
            # Full -Recurse over Enum scanned thousands of keys (most
            # protected) and was very slow.
            $keys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Enum' -Depth 4 -ErrorAction SilentlyContinue |
                Where-Object { $_.Name -match 'StorPort$' }
            $done = 0
            foreach ($k in $keys) {
                try {
                    Backup-RegValue -Path $k.PSPath -Name 'EnableIdlePowerManagement'
                    Set-ItemProperty -Path $k.PSPath -Name 'EnableIdlePowerManagement' -Value 0 -Type DWord -Force -ErrorAction Stop
                    $done++
                } catch {
                    Write-Log "could not set StorPort idle on $($k.Name) (key may be protected)" 'WARN'
                }
            }
            Write-Log "StorPort idle power management disabled on $done key(s)"
        }
        # --- Optimizer-inspired additions (2026-12-05) ---
        'perf-ui' {
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'HungAppTimeout' '1000' -Type String
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'WaitToKillAppTimeout' '2000' -Type String
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'AutoEndTasks' '1' -Type String
            Set-RegValue 'HKCU:\Control Panel\Desktop' 'MenuShowDelay' '0' -Type String
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'NoLowDiskSpaceChecks' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'DisallowShaking' 1
            # NOTE: the old code also set Hidden=1 here (show hidden files).
            # Removed — that is not a performance tweak and surprised users.
            Write-Log 'faster UI response applied (hung apps, menu delay, Aero Shake off)'
        }
        'anim-off' {
            Set-RegValue 'HKCU:\Control Panel\Desktop\WindowMetrics' 'MinAnimate' '0' -Type String
            Write-Log 'window animations disabled'
        }
        'visual-best' {
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' 'VisualFXSetting' 2
            Write-Log 'visual effects set to best performance'
        }
        'transparency-off' {
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' 'EnableTransparency' 0
            Write-Log 'transparency effects disabled'
        }
        'power-highperf' {
            try {
                $schemeOut = & powercfg /getactivescheme
                if ($schemeOut -match '([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})') {
                    Add-MiscBackup @{ Kind = 'PowerPlan'; Scheme = $Matches[1] }
                }
                & powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
                if (Assert-ExitCode 'powercfg /setactive') { Write-Log 'high performance power plan activated' }
            }
            catch { Write-Log "could not set power plan: $($_.Exception.Message)" 'WARN' }
        }
        'fast-startup-off' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' 'HiberbootEnabled' 0
            Write-Log 'fast startup disabled'
        }
        'hpet-off' {
            try {
                $hpetLine = (& bcdedit /enum) -match 'useplatformclock'
                if ($hpetLine) { Add-MiscBackup @{ Kind = 'Hpet'; Value = ([string]$hpetLine).Split()[-1] } }
                else { Add-MiscBackup @{ Kind = 'Hpet'; Value = 'absent' } }
                & bcdedit /set useplatformclock false
                if (Assert-ExitCode 'bcdedit /set useplatformclock') { Write-Log 'HPET disabled (restart to take effect)' }
            }
            catch { Write-Log "could not disable HPET: $($_.Exception.Message)" 'WARN' }
        }
        'game-mode' {
            Set-RegValue 'HKCU:\Software\Microsoft\GameBar' 'AutoGameModeEnabled' 1
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' 'HwSchMode' 2
            Write-Log 'Game Mode + hardware GPU scheduling enabled'
        }
        'bing-search-off' {
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' 'BingSearchEnabled' 0
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' 'CortanaConsent' 0
            Write-Log 'web search in Start (Bing) disabled'
        }
        'widgets-off' {
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'TaskbarDa' 0
            Write-Log 'Widgets disabled'
        }
        'copilot-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot' 'TurnOffWindowsCopilot' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'ShowCopilotButton' 0
            Write-Log 'Copilot disabled'
        }
        'recall-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' 'DisableAIDataAnalysis' 1
            Write-Log 'Recall AI snapshots disabled'
        }
        'typing-data-off' {
            Set-RegValue 'HKCU:\Software\Microsoft\InputPersonalization' 'RestrictImplicitTextCollection' 1
            Set-RegValue 'HKCU:\Software\Microsoft\InputPersonalization' 'HarvestContacts' 0
            Write-Log 'typing data collection disabled'
        }
        'feedback-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' 'DoNotShowFeedbackNotifications' 1
            Set-RegValue 'HKCU:\Software\Microsoft\Siuf\Rules' 'PeriodInNanoSeconds' 0
            Write-Log 'Windows feedback notifications disabled'
        }
        'shared-exp-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'EnableCdp' 0
            Write-Log 'shared experiences / Nearby sharing disabled'
        }
        'clipboard-off' {
            Set-RegValue 'HKCU:\Software\Microsoft\Clipboard' 'EnableClipboardHistory' 0
            Write-Log 'clipboard history disabled'
        }
        'biometrics-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Biometrics' 'Enabled' 0
            Write-Log 'biometrics (Windows Hello face/fingerprint) disabled'
        }
        'office-telemetry-off' {
            Set-RegValue 'HKCU:\Software\Microsoft\Office\16.0\OSM' 'EnableLogging' 0
            Set-RegValue 'HKCU:\Software\Microsoft\Office\16.0\OSM' 'EnableUpload' 0
            Set-RegValue 'HKCU:\Software\Microsoft\Office\Common\ClientTelemetry' 'DisableTelemetry' 1
            Write-Log 'Office telemetry disabled'
        }
        'browser-telemetry-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Mozilla\Firefox' 'DisableTelemetry' 1
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Google\Chrome' 'MetricsReportingEnabled' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Google\Chrome' 'ChromeCleanupEnabled' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Google\Chrome' 'ChromeCleanupReportingEnabled' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'MetricsReportingEnabled' 0
            Write-Log 'browser telemetry disabled (Firefox, Chrome, Edge)'
        }
        'defender-telemetry-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet' 'SpynetReporting' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet' 'SubmitSamplesConsent' 2
            Write-Log 'Defender telemetry disabled (cloud protection reduced)'
        }
        'telemetry-tasks-off' {
            $tasks = @(
                '\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser',
                '\Microsoft\Windows\Application Experience\ProgramDataUpdater',
                '\Microsoft\Windows\Customer Experience Improvement Program\Consolidator',
                '\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip',
                '\Microsoft\Windows\Autochk\Proxy',
                '\Microsoft\Windows\Application Experience\StartupAppTask'
            )
            $n = 0
            foreach ($t in $tasks) {
                try {
                    Disable-ScheduledTask -TaskPath ((Split-Path $t) + '\') -TaskName (Split-Path $t -Leaf) -ErrorAction Stop | Out-Null
                    $n++
                } catch {
                    Write-Log "telemetry task not found: $t" 'WARN'
                }
            }
            Write-Log "disabled $n telemetry scheduled task(s)"
        }
        'smartscreen-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'EnableSmartScreen' 0
            Write-Log 'SmartScreen disabled (download protection lowered)'
        }
        'wifi-sense-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Microsoft\PolicyManager\default\WiFi' 'AllowWiFiHotSpotReporting' 0
            Set-RegValue 'HKLM:\SOFTWARE\Microsoft\PolicyManager\default\WiFi' 'AllowAutoConnectToWiFiSenseHotspots' 0
            Write-Log 'Wi-Fi Sense disabled'
        }
        'teredo-off' {
            try {
                Add-MiscBackup @{ Kind = 'Teredo' }
                & netsh interface teredo set state disabled
                if (Assert-ExitCode 'netsh teredo disable') { Write-Log 'Teredo disabled' }
            }
            catch { Write-Log "could not disable Teredo: $($_.Exception.Message)" 'WARN' }
        }
        'dns-cloudflare' {
            try {
                # Skip virtual / VPN adapters — changing their DNS breaks VPNs.
                $adapters = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' -and -not $_.Virtual }
                foreach ($ad in $adapters) {
                    try {
                        $current = Get-DnsClientServerAddress -InterfaceIndex $ad.InterfaceIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
                        $servers = @()
                        if ($current -and $current.ServerAddresses) { $servers = @($current.ServerAddresses) }
                        Add-MiscBackup @{ Kind = 'Dns'; AdapterIndex = $ad.InterfaceIndex; Servers = $servers }
                        Set-DnsClientServerAddress -InterfaceIndex $ad.InterfaceIndex -ServerAddresses '1.1.1.1','1.0.0.1' -ErrorAction Stop
                        Write-Log "DNS set to Cloudflare on $($ad.Name)"
                    } catch {
                        Write-Log "could not set DNS on $($ad.Name): $($_.Exception.Message)" 'WARN'
                    }
                }
            } catch {
                Write-Log "could not set DNS: $($_.Exception.Message)" 'WARN'
            }
        }
        'auto-update-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU' 'NoAutoUpdate' 1
            Write-Log 'automatic Windows updates disabled (update manually)'
        }
        'drivers-update-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate' 'ExcludeWUDriversInQualityUpdate' 1
            Write-Log 'drivers excluded from Windows Update'
        }
        'store-updates-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\WindowsStore' 'AutoDownload' 2
            Write-Log 'Microsoft Store auto-updates disabled'
        }
        'utc-time' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\TimeZoneInformation' 'RealTimeIsUniversal' 1
            Write-Log 'UTC time enabled (helps dual-boot with Linux)'
        }
        'taskbar-search-hide' {
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' 'SearchboxTaskbarMode' 0
            Write-Log 'taskbar search box hidden'
        }
        'svc-diagtrack' { Set-ServiceOff 'DiagTrack' }
        'svc-dmwappush' { Set-ServiceOff 'dmwappushservice' }
        'svc-sysmain' { Set-ServiceOff 'SysMain' }
        'svc-wsearch' { Set-ServiceOff 'WSearch' }
        'svc-spooler' { Set-ServiceOff 'Spooler' }
        'svc-fax' { Set-ServiceOff 'Fax' }
        'svc-xbox' {
            Set-ServiceOff 'XblGameSave'
            Set-ServiceOff 'XboxGipSvc'
            Set-ServiceOff 'XboxNetApiSvc'
            Write-Log 'Xbox Live services disabled'
        }
        'svc-bluetooth' { Set-ServiceOff 'bthserv' }
        'svc-nvidia-telemetry' { Set-ServiceOff 'NvTelemetryContainer' }
        'clean-temp' {
            $removed = 0
            foreach ($dir in @($env:TEMP, 'C:\Windows\Temp')) {
                if ($dir -and (Test-Path $dir)) {
                    foreach ($it in (Get-ChildItem -Path $dir -Force -ErrorAction SilentlyContinue)) {
                        if ($it.FullName -eq $script:LogDir) { continue }
                        try { Remove-Item -Path $it.FullName -Recurse -Force -ErrorAction Stop; $removed++ } catch { }
                    }
                }
            }
            Write-Log "temp files cleaned ($removed item(s) removed — deleted files cannot be undone)"
        }
        'clean-update-cache' {
            # v10: back the service state up — if the script crashes
            # between stop and start, Undo can still restart it.
            Backup-ServiceState -Name 'wuauserv'
            try { Stop-Service -Name 'wuauserv' -Force -ErrorAction SilentlyContinue } catch { }
            $removed = 0
            $dl = 'C:\Windows\SoftwareDistribution\Download'
            if (Test-Path $dl) {
                foreach ($it in (Get-ChildItem -Path $dl -Force -ErrorAction SilentlyContinue)) {
                    try { Remove-Item -Path $it.FullName -Recurse -Force -ErrorAction Stop; $removed++ } catch { }
                }
            }
            try { Start-Service -Name 'wuauserv' -ErrorAction SilentlyContinue } catch { }
            Write-Log "Windows Update download cache cleared ($removed item(s) removed — deleted files cannot be undone)"
        }
        'clean-recycle' {
            try { Clear-RecycleBin -Force -ErrorAction Stop; Write-Log 'Recycle Bin emptied (cannot be undone)' }
            catch { Write-Log "could not empty Recycle Bin: $($_.Exception.Message)" 'WARN' }
        }
        'flush-dns' {
            try {
                & ipconfig /flushdns | Out-Null
                if (Assert-ExitCode 'ipconfig /flushdns') { Write-Log 'DNS cache flushed' }
            }
            catch { Write-Log "could not flush DNS: $($_.Exception.Message)" 'WARN' }
        }
        'startup-delay' {
            Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize' 'StartupDelayInMSec' 0
            Write-Log 'startup delay disabled (desktop apps start immediately)'
        }
        'power-throttling-off' {
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling' 'PowerThrottlingOff' 1
            Write-Log 'Power Throttling disabled'
        }
        'nagle-off' {
            # TCPNoDelay + TcpAckFrequency on every interface: lower latency
            # in games, at the cost of slightly more small packets.
            $ifaces = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces' -ErrorAction SilentlyContinue
            $n = 0
            foreach ($iface in $ifaces) {
                try {
                    Backup-RegValue -Path $iface.PSPath -Name 'TCPNoDelay'
                    Backup-RegValue -Path $iface.PSPath -Name 'TcpAckFrequency'
                    Set-ItemProperty -Path $iface.PSPath -Name 'TCPNoDelay' -Value 1 -Type DWord -Force -ErrorAction Stop
                    Set-ItemProperty -Path $iface.PSPath -Name 'TcpAckFrequency' -Value 1 -Type DWord -Force -ErrorAction Stop
                    $n++
                } catch { Write-Log "could not set Nagle off on $($iface.Name)" 'WARN' }
            }
            Write-Log "Nagle algorithm disabled on $n interface(s)"
        }
        # --- Privacy fold-in (v7) — app permissions ---
        # All use the per-user ConsentStore value the Settings privacy page
        # itself writes: Value = 'Deny' (REG_SZ). HKCU, so it covers the
        # current user only — same as flipping the toggle in Settings.
        'app-camera-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam' 'Value' 'Deny' 'String'
            Write-Log 'app access to camera disabled'
        }
        'app-mic-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone' 'Value' 'Deny' 'String'
            Write-Log 'app access to microphone disabled'
        }
        'app-contacts-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts' 'Value' 'Deny' 'String'
            Write-Log 'app access to contacts disabled'
        }
        'app-calendar-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments' 'Value' 'Deny' 'String'
            Write-Log 'app access to calendar disabled'
        }
        'app-phonecalls-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCall' 'Value' 'Deny' 'String'
            Write-Log 'app access to phone calls disabled'
        }
        'app-callhistory-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\phoneCallHistory' 'Value' 'Deny' 'String'
            Write-Log 'app access to call history disabled'
        }
        'app-email-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email' 'Value' 'Deny' 'String'
            Write-Log 'app access to email disabled'
        }
        'app-tasks-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userDataTasks' 'Value' 'Deny' 'String'
            Write-Log 'app access to tasks disabled'
        }
        'app-messages-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\chat' 'Value' 'Deny' 'String'
            Write-Log 'app access to messages disabled'
        }
        'app-notif-access-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener' 'Value' 'Deny' 'String'
            Write-Log 'app access to notifications disabled (apps can no longer read your notifications)'
        }
        'app-accountinfo-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation' 'Value' 'Deny' 'String'
            Write-Log 'app access to account info disabled'
        }
        'app-diagnostics-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics' 'Value' 'Deny' 'String'
            Write-Log 'app access to diagnostics info disabled'
        }
        'app-documents-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\documentsLibrary' 'Value' 'Deny' 'String'
            Write-Log 'app access to documents disabled'
        }
        'app-images-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\picturesLibrary' 'Value' 'Deny' 'String'
            Write-Log 'app access to pictures disabled'
        }
        'app-videos-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\videosLibrary' 'Value' 'Deny' 'String'
            Write-Log 'app access to videos disabled'
        }
        'app-motion-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\activity' 'Value' 'Deny' 'String'
            Write-Log 'app access to motion data disabled'
        }
        'app-radios-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\radios' 'Value' 'Deny' 'String'
            Write-Log 'app access to radios (Wi-Fi/Bluetooth) disabled'
        }
        # --- Privacy fold-in (v7) — Windows lock screen, search, tips ---
        'spotlight-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'RotatingLockScreenEnabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'RotatingLockScreenOverlayEnabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\CloudContent' 'DisableWindowsSpotlightFeatures' 1
            Write-Log 'Windows Spotlight & lock screen fun facts disabled'
        }
        'lockscreen-notif-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'DisableLockScreenAppNotifications' 1
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings' 'LockScreenToastEnabled' 0
            Write-Log 'notifications on lock screen disabled'
        }
        'cloud-search-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search' 'AllowCloudSearch' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings' 'IsMSACloudSearchEnabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings' 'IsAADCloudSearchEnabled' 0
            Write-Log 'cloud content search disabled (Microsoft + work/school accounts)'
        }
        'search-history-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Search' 'HistoryViewEnabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Search' 'DeviceHistoryEnabled' 0
            Write-Log 'device search history disabled'
        }
        'meetnow-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer' 'HideSCAMeetNow' 1
            Write-Log 'Meet Now icon disabled (Windows 10)'
        }
        'people-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\People' 'PeopleBand' 0
            Write-Log 'People icon in taskbar disabled (Windows 10)'
        }
        'tips-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-338389Enabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SoftLandingEnabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-338393Enabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-353698Enabled' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'Start_IrisRecommendations' 0
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\UserProfileEngagement' 'ScoobeSystemSettingEnabled' 0
            Write-Log 'tips, tricks & suggestions disabled (Start, Settings, setup offers, timeline)'
        }
        'toast-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications' 'ToastEnabled' 0
            Write-Log 'app notifications (banners) disabled'
        }
        'text-suggest-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\TabletTip\1.7' 'EnableTextPrediction' 0
            Write-Log 'text suggestions on software keyboard disabled'
        }
        'lang-list-off' {
            Set-RegValue 'HKCU:\Control Panel\International\User Profile' 'HttpAcceptLanguageOptOut' 1
            Write-Log 'websites can no longer access your language list'
        }
        'wmp-diag-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\MediaPlayer\Preferences' 'UsageTracking' 0
            Write-Log 'Windows Media Player diagnostics disabled (legacy Player only)'
        }
        'trackprogs-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'Start_TrackProgs' 0
            Write-Log 'Windows no longer tracks app launches (Start & search history)'
        }
        'delivery-opt-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' 'DODownloadMode' 0
            Write-Log 'Delivery Optimization disabled (updates come from Microsoft only, no P2P sharing)'
        }
        'voice-lock-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Speech_OneCore\Preferences' 'VoiceActivationEnableAboveLockscreen' 0
            Write-Log 'voice activation above lock screen disabled'
        }
        'store-search-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\Explorer' 'DisableSearchBoxSuggestions' 1
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\SearchSettings' 'IsWebSuggestionsEnabled' 0
            Write-Log 'Store & web suggestions in Start search disabled (also hides recent entries in File Explorer search box)'
        }
        # --- Privacy fold-in (v7) — sync ---
        # SettingSync policies: value 2 = do not sync (off by default, the
        # user can still turn it back on in Settings). Value 1 would hard
        # disable it; 2 is the documented "do not sync" value.
        'sync-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync' 'DisableSettingSync' 2
            Write-Log 'sync of all settings disabled'
        }
        'sync-design-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync' 'DisablePersonalizationSettingSync' 2
            Write-Log 'sync of design (theme) settings disabled'
        }
        'sync-browser-off' {
            Set-RegValue 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings' 'Enabled' 0
            Write-Log 'sync of browser settings disabled'
        }
        'sync-credentials-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync' 'DisableCredentialsSettingSync' 2
            Write-Log 'sync of credentials (passwords) disabled'
        }
        'sync-language-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync' 'DisableLanguageSettingSync' 2
            Write-Log 'sync of language settings disabled'
        }
        # --- Privacy fold-in (v7) — Edge (all HKLM Edge policies) ---
        'edge-tracking-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'TrackingPrevention' 3
            Write-Log 'Edge tracking prevention set to Strict (may break parts of some sites)'
        }
        'edge-prediction-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'NetworkPredictionOptions' 2
            Write-Log 'Edge page prediction (preload) disabled'
        }
        'edge-search-suggest-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'SearchSuggestEnabled' 0
            Write-Log 'Edge search & website suggestions disabled'
        }
        'edge-autofill-address-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'AutofillAddressEnabled' 0
            Write-Log 'Edge address autofill (form suggestions) disabled'
        }
        'edge-autofill-cc-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'AutofillCreditCardEnabled' 0
            Write-Log 'Edge credit-card autofill disabled'
        }
        'edge-shopping-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'EdgeShoppingAssistantEnabled' 0
            Write-Log 'Edge shopping assistant disabled'
        }
        'edge-bar-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'StandaloneHubsSidebarEnabled' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'WebWidgetAllowed' 0
            Write-Log 'Edge bar disabled'
        }
        'edge-sidebar-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'HubsSidebarEnabled' 0
            Write-Log 'Edge Sidebar disabled'
        }
        'edge-feedback-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'UserFeedbackAllowed' 0
            Write-Log 'Edge user feedback in toolbar disabled'
        }
        'edge-firstrun-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'HideFirstRunExperience' 1
            Write-Log 'Edge first-run experience & splash screen hidden'
        }
        'edge-spotlight-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'SpotlightExperiencesAndRecommendationsEnabled' 0
            Write-Log 'Edge spotlight experiences & recommendations disabled'
        }
        'edge-ntp-content-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'NewTabPageContentEnabled' 0
            Write-Log 'Edge new tab page content disabled'
        }
        'edge-ntp-bingchat-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'NewTabPageBingChatEnabled' 0
            Write-Log 'Edge Bing Chat on new tab page disabled'
        }
        'edge-ai-themes-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'AIGenThemesEnabled' 0
            Write-Log 'Edge AI-generated themes disabled'
        }
        'edge-ai-apis-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'BuiltInAIAPIsEnabled' 0
            Write-Log 'Edge built-in AI APIs for websites disabled'
        }
        'edge-compose-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'ComposeInlineEnabled' 0
            Write-Log 'Edge inline Compose disabled'
        }
        'edge-copilot-context-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'CopilotPageContext' 0
            Write-Log 'Edge Copilot access to page context disabled'
        }
        'edge-spellcheck-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'MicrosoftEditorProofingEnabled' 0
            Write-Log 'Edge enhanced spell checking disabled (falls back to local spell check)'
        }
        'edge-signin-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'WebToBrowserSignInEnabled' 0
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'SeamlessWebToBrowserSignInEnabled' 0
            Write-Log 'Edge automatic sign-in from web to browser disabled (manual sign-in still works)'
        }
        'edge-defaultbrowser-off' {
            Set-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' 'DefaultBrowserSettingEnabled' 0
            Write-Log 'Edge prompts to make it the default browser disabled'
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

# ---------------- Discord RAM saver ----------------
# Discord is Electron (a Chromium browser in disguise), so it will never
# be tiny — but these fixes trim the fat: no GPU process, no stale cache,
# no autostart. Restarting Discord also clears the memory it leaks over
# time. The overlay / GIF autoplay / Reduced Motion toggles live in
# Discord's own settings store, not in a file — WinSlim cannot flip them,
# so the Discord tab tells her where to find them instead.
$script:DiscordTweaks = @(
    @{ Id = 'discord-hwa-off';       Name = 'Discord: Hardware Acceleration off (less GPU memory)'; Checked = $true }
    @{ Id = 'discord-cache-clear';   Name = 'Discord: Clear cache (Cache, Code Cache, GPUCache)';   Checked = $true }
    @{ Id = 'discord-autostart-off'; Name = 'Discord: Do not start with Windows';                  Checked = $true }
)

function Get-DiscordRamMB {
    try {
        $procs = Get-Process -Name 'discord' -ErrorAction SilentlyContinue
        if (-not $procs) { return 0 }
        return [math]::Round((($procs | Measure-Object -Property WorkingSet64 -Sum).Sum / 1MB), 0)
    } catch { return 0 }
}

function Get-DiscordAppDataPath {
    Join-Path $env:APPDATA 'Discord'
}

function Stop-Discord {
    # Returns $true if Discord was running (so the caller can restart it).
    $procs = Get-Process -Name 'discord' -ErrorAction SilentlyContinue
    if (-not $procs) { return $false }
    try { Stop-Process -Name 'discord' -Force -ErrorAction Stop } catch { }
    for ($i = 0; $i -lt 20; $i++) {
        Start-Sleep -Milliseconds 500
        if (-not (Get-Process -Name 'discord' -ErrorAction SilentlyContinue)) { break }
    }
    if (Get-Process -Name 'discord' -ErrorAction SilentlyContinue) {
        Write-Log 'Discord did not close — cache/settings changes were skipped' 'WARN'
    } else {
        Write-Log 'Discord closed'
    }
    return $true
}

function Start-Discord {
    $updater = Join-Path $env:LOCALAPPDATA 'Discord\Update.exe'
    if (-not (Test-Path $updater)) {
        Write-Log 'Discord updater not found — start Discord yourself' 'WARN'
        return $false
    }
    Start-Process -FilePath $updater -ArgumentList '--processStart Discord.exe' | Out-Null
    Write-Log 'Discord restarting...'
    return $true
}

function Backup-DiscordSettings {
    param([string]$SettingsPath)
    if (-not (Test-Path $SettingsPath)) { return $null }
    # The original is already backed up — a second copy would only hold the
    # post-first-change state and could overwrite the original.
    if ($script:BackupMisc | Where-Object { $_.Kind -eq 'DiscordSettings' }) { return $null }
    $file = Join-Path $script:LogDir ("discord-settings-backup-{0:yyyyMMdd-HHmmss}.json" -f (Get-Date))
    Copy-Item -Path $SettingsPath -Destination $file -Force
    Add-MiscBackup @{ Kind = 'DiscordSettings'; BackupFile = $file; SettingsPath = $SettingsPath }
    Write-Log "Discord settings backed up to $file"
    return $file
}

function Set-DiscordSettingsKeys {
    param([hashtable]$Keys)
    $settingsPath = Join-Path (Get-DiscordAppDataPath) 'settings.json'
    if (-not (Test-Path $settingsPath)) {
        Write-Log 'Discord settings.json not found — is Discord installed?' 'WARN'
        return $false
    }
    if (Get-Process -Name 'discord' -ErrorAction SilentlyContinue) {
        Write-Log 'Discord is still running — settings change skipped (close it first)' 'WARN'
        return $false
    }
    Backup-DiscordSettings -SettingsPath $settingsPath | Out-Null
    try {
        $settings = Get-Content -Path $settingsPath -Raw | ConvertFrom-Json
    } catch {
        Write-Log "could not read Discord settings.json: $($_.Exception.Message)" 'WARN'
        return $false
    }
    # v10: an empty (0-byte) settings.json parses to $null, not an error
    # — in v9 Add-Member then failed and the file was overwritten with
    # the literal text "null", corrupting Discord's settings.
    if ($null -eq $settings -or $settings -is [array]) {
        $settings = [pscustomobject]@{}
    }
    foreach ($k in $Keys.Keys) {
        $settings | Add-Member -NotePropertyName $k -NotePropertyValue $Keys[$k] -Force
    }
    $settings | ConvertTo-Json -Depth 5 | Set-Content -Path $settingsPath -Encoding UTF8
    Write-Log ("Discord settings updated: " + (($Keys.Keys | ForEach-Object { "$_=$($Keys[$_])" }) -join ', '))
    return $true
}

function Clear-DiscordCache {
    $base = Get-DiscordAppDataPath
    if (-not (Test-Path $base)) { Write-Log 'Discord folder not found — is Discord installed?' 'WARN'; return }
    if (Get-Process -Name 'discord' -ErrorAction SilentlyContinue) {
        Write-Log 'Discord is still running — cache clear skipped (close it first)' 'WARN'
        return
    }
    $freed = 0; $removed = 0
    foreach ($dir in @('Cache', 'Code Cache', 'GPUCache')) {
        $p = Join-Path $base $dir
        if (Test-Path $p) {
            $size = (Get-ChildItem -Path $p -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
            try {
                Remove-Item -Path $p -Recurse -Force -ErrorAction Stop
                $freed += $size; $removed++
            } catch { Write-Log "could not clear Discord $dir cache: $($_.Exception.Message)" 'WARN' }
        }
    }
    Write-Log "Discord cache cleared ($removed folder(s), $([math]::Round($freed / 1MB, 1)) MB freed — deleted cache cannot be undone)"
}

function Set-DiscordAutostartOff {
    $runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
    if (Test-Path $runKey) {
        # v10: reading a missing value name directly throws under
        # StrictMode, so in v9 this crashed whenever Discord was NOT in
        # startup — and the OPEN_ON_STARTUP change below never ran.
        $runProps = Get-ItemProperty -Path $runKey -ErrorAction SilentlyContinue
        $hasValue = ($null -ne $runProps) -and ($null -ne $runProps.PSObject.Properties['Discord'])
        if ($hasValue) {
            Backup-RegValue -Path $runKey -Name 'Discord'
            Remove-ItemProperty -Path $runKey -Name 'Discord' -ErrorAction SilentlyContinue
            Write-Log 'Discord removed from Windows startup (Run key)'
        } else {
            Write-Log 'Discord was not in Windows startup (Run key) — nothing to remove'
        }
    }
    Set-DiscordSettingsKeys @{ OPEN_ON_STARTUP = $false } | Out-Null
}

function Apply-DiscordTweak {
    param([string]$Id, [switch]$DryRun)
    if ($DryRun) { Write-Log "[DRY RUN] would apply Discord fix: $Id"; return }
    switch ($Id) {
        'discord-hwa-off' {
            if (Set-DiscordSettingsKeys @{ HARDWARE_ACCELERATION = $false }) {
                Write-Log 'Discord Hardware Acceleration turned off (restart Discord to take effect)'
            }
        }
        'discord-cache-clear' { Clear-DiscordCache }
        'discord-autostart-off' { Set-DiscordAutostartOff }
        default { Write-Log "unknown discord tweak: $Id" 'WARN' }
    }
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


# ---------------- Windows Update profiles (v7) ----------------
$script:UpdatePolicyKey = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
$script:UpdateAuKey     = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'

function Remove-RegValue {
    # Remove one registry value, backing up the original first so Undo can
    # restore it. Removing (not zeroing) a policy value is what returns
    # control to Windows: a present-but-0 policy can still show as managed.
    param([string]$Path, [string]$Name)
    Backup-RegValue -Path $Path -Name $Name
    if (Test-Path $Path) {
        Remove-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    }
    Write-Log "removed policy $Path\$Name"
}

function Set-ServiceManual {
    # Restore a service to Manual startup (the documented default for
    # wuauserv) and start it. Backs up the current state first, like
    # Set-ServiceOff does, so Undo restores the previous startup type.
    # NOTE: this sets Start=3 (demand start). The stock "Manual (Trigger
    # Start)" also carries trigger info that Set-Service does not restore;
    # functionally identical for update scans, but not byte-for-byte.
    param([string]$Name)
    $svc = Get-Service -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $svc) { Write-Log "service $Name not present, skipped"; return }
    Backup-ServiceState -Name $Name
    Set-Service -Name $Name -StartupType Manual -ErrorAction SilentlyContinue
    try { Start-Service -Name $Name -ErrorAction Stop } catch { }
    Write-Log "service $Name restored to Manual startup"
}

# Update scheduled-task paths. Tasks are enumerated under these paths
# instead of hardcoding task names: the exact task set varies by Windows
# version, and several UpdateOrchestrator tasks are ACL-protected (owned
# by SYSTEM) so Disable/Enable can fail per task.
$script:UpdateTaskPaths = @(
    '\Microsoft\Windows\WindowsUpdate\',
    '\Microsoft\Windows\UpdateOrchestrator\'
)

function Set-UpdateTasks {
    # Disable or re-enable every scheduled task found under the Windows
    # Update task paths. Per-task try/catch: protected tasks (e.g. some
    # UpdateOrchestrator tasks) refuse even as admin; those are logged as
    # WARN and the rest still apply.
    param([ValidateSet('Disable','Enable')][string]$Action, [switch]$DryRun)
    $done = 0; $failed = 0
    foreach ($path in $script:UpdateTaskPaths) {
        $tasks = @(Get-ScheduledTask -TaskPath $path -ErrorAction SilentlyContinue)
        foreach ($t in $tasks) {
            if ($DryRun) {
                Write-Log "[DRY RUN] would $Action.ToLower() scheduled task $($t.TaskPath)$($t.TaskName)"
                $done++
                continue
            }
            try {
                if ($Action -eq 'Disable') {
                    Disable-ScheduledTask -TaskPath $t.TaskPath -TaskName $t.TaskName -ErrorAction Stop | Out-Null
                } else {
                    Enable-ScheduledTask -TaskPath $t.TaskPath -TaskName $t.TaskName -ErrorAction Stop | Out-Null
                }
                $done++
            } catch {
                $failed++
                Write-Log "could not $Action.ToLower() scheduled task $($t.TaskPath)$($t.TaskName): $($_.Exception.Message)" 'WARN'
            }
        }
    }
    if (-not $DryRun) { Write-Log "$Action`d $done update scheduled task(s) ($failed could not be changed — see warnings above)" }
    return $done
}

function Clear-UpdateDownloadCache {
    # Same behaviour as the existing 'clean-update-cache' tweak: delete the
    # contents of C:\Windows\SoftwareDistribution\Download. The caller owns
    # the wuauserv state (Disable stops it first and never restarts it).
    # Deleted files cannot be undone.
    param([switch]$DryRun)
    $dl = 'C:\Windows\SoftwareDistribution\Download'
    if (-not (Test-Path $dl)) { Write-Log 'update download cache folder not present, nothing to clear'; return 0 }
    $items = @(Get-ChildItem -Path $dl -Force -ErrorAction SilentlyContinue)
    if ($DryRun) {
        Write-Log "[DRY RUN] would clear Windows Update download cache ($($items.Count) item(s) in $dl — deleted files cannot be undone)"
        return $items.Count
    }
    $removed = 0
    foreach ($it in $items) {
        try { Remove-Item -Path $it.FullName -Recurse -Force -ErrorAction Stop; $removed++ } catch { }
    }
    Write-Log "Windows Update download cache cleared ($removed item(s) removed — deleted files cannot be undone)"
    return $removed
}

function Apply-UpdateProfile {
    param(
        [ValidateSet('Recommended','Default','Disable')][string]$Profile,
        [switch]$DryRun
    )
    $lbl = $window.FindName('LblUpdatesStatus')
    if ($DryRun) { Write-Log "[DRY RUN] update profile: $Profile" }

    switch ($Profile) {
        'Recommended' {
            if ($osName -like '*Home*') {
                Write-Log 'note: this PC looks like a Windows Home edition — deferral policies are honoured on Pro / Enterprise / Education, and may be ignored here' 'WARN'
            }
            if ($DryRun) {
                Write-Log '[DRY RUN] would set DeferFeatureUpdates=1, DeferFeatureUpdatesPeriodInDays=365 (feature updates deferred 365 days)'
                Write-Log '[DRY RUN] would set DeferQualityUpdates=1, DeferQualityUpdatesPeriodInDays=4 (quality updates deferred 4 days)'
                Write-Log '[DRY RUN] would set ExcludeWUDriversInQualityUpdate=1 (drivers excluded from quality updates)'
                Write-Log '[DRY RUN] would set AUOptions=3 (download automatically, notify when ready to install)'
                Write-Log '[DRY RUN] would remove NoAutoUpdate if present (it would override the notify setting)'
                Write-Log '[DRY RUN] would restore the wuauserv service to Manual startup and re-enable update scheduled tasks'
            } else {
                Set-RegValue $script:UpdatePolicyKey 'DeferFeatureUpdates' 1
                Set-RegValue $script:UpdatePolicyKey 'DeferFeatureUpdatesPeriodInDays' 365
                Set-RegValue $script:UpdatePolicyKey 'DeferQualityUpdates' 1
                Set-RegValue $script:UpdatePolicyKey 'DeferQualityUpdatesPeriodInDays' 4
                Set-RegValue $script:UpdatePolicyKey 'ExcludeWUDriversInQualityUpdate' 1
                Set-RegValue $script:UpdateAuKey 'AUOptions' 3
                Remove-RegValue $script:UpdateAuKey 'NoAutoUpdate'
                # NOTE (beyond the reference screenshots): without this,
                # Recommended is a no-op on a PC that previously had
                # Disable applied.
                Set-ServiceManual 'wuauserv'
                Set-UpdateTasks -Action 'Enable' | Out-Null
                Write-Log 'update profile applied: Recommended (feature updates deferred 365 days, quality updates deferred 4 days, drivers excluded, notify when ready to install)'
            }
            if (-not $DryRun) { $lbl.Text = 'Recommended profile applied. Feature updates deferred 365 days, quality updates 4 days. Restart Windows for it to take full effect.' }
        }
        'Default' {
            if ($DryRun) {
                Write-Log '[DRY RUN] would remove the Windows Update policy values: DeferFeatureUpdates, DeferFeatureUpdatesPeriodInDays, DeferQualityUpdates, DeferQualityUpdatesPeriodInDays, ExcludeWUDriversInQualityUpdate'
                Write-Log '[DRY RUN] would remove the Automatic Update policy values: NoAutoUpdate, AUOptions'
                Write-Log '[DRY RUN] would restore the wuauserv service to Manual startup and re-enable update scheduled tasks'
            } else {
                Remove-RegValue $script:UpdatePolicyKey 'DeferFeatureUpdates'
                Remove-RegValue $script:UpdatePolicyKey 'DeferFeatureUpdatesPeriodInDays'
                Remove-RegValue $script:UpdatePolicyKey 'DeferQualityUpdates'
                Remove-RegValue $script:UpdatePolicyKey 'DeferQualityUpdatesPeriodInDays'
                Remove-RegValue $script:UpdatePolicyKey 'ExcludeWUDriversInQualityUpdate'
                Remove-RegValue $script:UpdateAuKey 'NoAutoUpdate'
                Remove-RegValue $script:UpdateAuKey 'AUOptions'
                Set-ServiceManual 'wuauserv'
                Set-UpdateTasks -Action 'Enable' | Out-Null
                Write-Log 'update profile applied: Windows Default (WinSlim update policies removed, service and scheduled tasks restored)'
            }
            if (-not $DryRun) { $lbl.Text = 'Windows Default restored. WinSlim update policies removed — restart Windows for it to take full effect.' }
        }
        'Disable' {
            Write-Log 'update profile: Disable Updates — security updates will NOT be installed while this profile is active' 'WARN'
            if ($DryRun) {
                Write-Log '[DRY RUN] would set NoAutoUpdate=1 (automatic updates disabled)'
                Write-Log '[DRY RUN] would stop the wuauserv service and set its startup to Disabled'
                Write-Log '[DRY RUN] would disable the update scheduled tasks'
                Clear-UpdateDownloadCache -DryRun | Out-Null
            } else {
                Set-RegValue $script:UpdateAuKey 'NoAutoUpdate' 1
                Set-ServiceOff 'wuauserv'
                Set-UpdateTasks -Action 'Disable' | Out-Null
                Clear-UpdateDownloadCache | Out-Null
                Write-Log 'update profile applied: Disable Updates (automatic updates off, wuauserv disabled, update tasks disabled, download cache cleared)'
            }
            if (-not $DryRun) { $lbl.Text = 'Updates DISABLED. Security updates will not install while this profile is active — use Restore Defaults to undo it.' }
        }
    }
}

function Update-UpdatesStatus {
    $lbl = $window.FindName('LblUpdatesStatus')
    $svc = Get-Service -Name 'wuauserv' -ErrorAction SilentlyContinue
    $noAuto = $null; $deferF = $null; $deferQ = $null
    try { $noAuto = (Get-ItemProperty -Path $script:UpdateAuKey -Name 'NoAutoUpdate' -ErrorAction Stop).NoAutoUpdate } catch { }
    try { $deferF = (Get-ItemProperty -Path $script:UpdatePolicyKey -Name 'DeferFeatureUpdatesPeriodInDays' -ErrorAction Stop).DeferFeatureUpdatesPeriodInDays } catch { }
    try { $deferQ = (Get-ItemProperty -Path $script:UpdatePolicyKey -Name 'DeferQualityUpdatesPeriodInDays' -ErrorAction Stop).DeferQualityUpdatesPeriodInDays } catch { }
    if ($noAuto -eq 1 -or ($null -ne $svc -and "$($svc.StartType)" -eq 'Disabled')) {
        $lbl.Text = 'Current: updates DISABLED (automatic updates off and/or the Windows Update service is disabled). Use Restore Defaults to undo.'
    } elseif ($null -ne $deferF -or $null -ne $deferQ) {
        $lbl.Text = "Current: Recommended-style deferral active (feature updates deferred $(if ($null -ne $deferF) { $deferF } else { '—' }) days, quality updates deferred $(if ($null -ne $deferQ) { $deferQ } else { '—' }) days)."
    } else {
        $lbl.Text = 'Current: Windows Default — no WinSlim update policies are set.'
    }
}

# ---------------- GUI (WPF, dark theme) ----------------
$osName = 'Windows'
try { $osName = (Get-ComputerInfo -Property WindowsProductName -ErrorAction Stop).WindowsProductName } catch { }

$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="WinSlim 10.0 Final — Windows Debloat &amp; Tweaks"
        Width="880" Height="620"
        WindowStartupLocation="CenterScreen"
        Background="#16161F" Foreground="#EDEDF2"
        FontFamily="Segoe UI">
  <Window.Resources>
    <!-- Toggle switch -->
    <Style x:Key="SwitchToggle" TargetType="ToggleButton">
      <Setter Property="Width" Value="46"/>
      <Setter Property="Height" Value="24"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="ToggleButton">
            <Border x:Name="Track" Width="46" Height="24" CornerRadius="12" Background="#3A3A4D">
              <Ellipse x:Name="Thumb" Width="18" Height="18" Fill="#EDEDF2" HorizontalAlignment="Left" Margin="3,0,0,0"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Track" Property="Background" Value="#8B5CF6"/>
                <Setter TargetName="Thumb" Property="HorizontalAlignment" Value="Right"/>
                <Setter TargetName="Thumb" Property="Margin" Value="0,0,3,0"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
    <!-- Sidebar nav button -->
    <Style x:Key="NavButton" TargetType="Button">
      <Setter Property="Background" Value="Transparent"/>
      <Setter Property="Foreground" Value="#C9C9DA"/>
      <Setter Property="FontSize" Value="14"/>
      <Setter Property="HorizontalContentAlignment" Value="Left"/>
      <Setter Property="Padding" Value="16,10,10,10"/>
      <Setter Property="Margin" Value="0,2,0,2"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
              <ContentPresenter/>
            </Border>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
      <Style.Triggers>
        <Trigger Property="IsMouseOver" Value="True">
          <Setter Property="Background" Value="#2A2A3D"/>
          <Setter Property="Foreground" Value="White"/>
        </Trigger>
      </Style.Triggers>
    </Style>
    <!-- Primary action button -->
    <Style x:Key="AccentButton" TargetType="Button">
      <Setter Property="Background" Value="#8B5CF6"/>
      <Setter Property="Foreground" Value="White"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Padding" Value="16,9,16,9"/>
      <Setter Property="Margin" Value="0,0,8,0"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center"/>
            </Border>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
      <Style.Triggers>
        <Trigger Property="IsMouseOver" Value="True">
          <Setter Property="Background" Value="#7C3AED"/>
        </Trigger>
        <Trigger Property="IsEnabled" Value="False">
          <Setter Property="Background" Value="#3A3A4D"/>
          <Setter Property="Foreground" Value="#9A9AB0"/>
        </Trigger>
      </Style.Triggers>
    </Style>
    <!-- Danger action button -->
    <Style x:Key="DangerButton" TargetType="Button">
      <Setter Property="Background" Value="#EF4444"/>
      <Setter Property="Foreground" Value="White"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Padding" Value="16,9,16,9"/>
      <Setter Property="Margin" Value="0,0,8,0"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center"/>
            </Border>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
      <Style.Triggers>
        <Trigger Property="IsMouseOver" Value="True">
          <Setter Property="Background" Value="#DC2626"/>
        </Trigger>
        <Trigger Property="IsEnabled" Value="False">
          <Setter Property="Background" Value="#3A3A4D"/>
          <Setter Property="Foreground" Value="#9A9AB0"/>
        </Trigger>
      </Style.Triggers>
    </Style>
    <!-- Ghost button -->
    <Style x:Key="GhostButton" TargetType="Button">
      <Setter Property="Background" Value="#232336"/>
      <Setter Property="Foreground" Value="#C9C9DA"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="Padding" Value="14,9,14,9"/>
      <Setter Property="Margin" Value="0,0,8,0"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center"/>
            </Border>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
      <Style.Triggers>
        <Trigger Property="IsMouseOver" Value="True">
          <Setter Property="Background" Value="#2A2A3D"/>
          <Setter Property="Foreground" Value="White"/>
        </Trigger>
      </Style.Triggers>
    </Style>
  </Window.Resources>
  <Grid>
    <Grid.ColumnDefinitions>
      <ColumnDefinition Width="200"/>
      <ColumnDefinition Width="*"/>
    </Grid.ColumnDefinitions>
    <!-- Sidebar -->
    <Border Grid.Column="0" Background="#1E1E2E" Padding="14">
      <StackPanel>
        <TextBlock Text="WinSlim" FontSize="24" FontWeight="Bold" Foreground="White" Margin="4,6,0,0"/>
        <TextBlock Text="v10.6" FontSize="12" Foreground="#8B5CF6" FontWeight="SemiBold" Margin="4,0,0,0"/>
        <TextBlock x:Name="LblOs" Text="Windows" FontSize="12" Foreground="#9A9AB0" Margin="4,2,0,20"/>
        <Button x:Name="NavHome" Style="{StaticResource NavButton}" Content="Home"/>
        <Button x:Name="NavDebloat" Style="{StaticResource NavButton}" Content="Debloat"/>
        <Button x:Name="NavTweaks" Style="{StaticResource NavButton}" Content="Tweaks"/>
        <Button x:Name="NavPrivacy" Style="{StaticResource NavButton}" Content="Privacy"/>
        <Button x:Name="NavInstall" Style="{StaticResource NavButton}" Content="Install"/>
        <Button x:Name="NavDiscord" Style="{StaticResource NavButton}" Content="Discord"/>
        <Button x:Name="NavUpdates" Style="{StaticResource NavButton}" Content="Updates"/>
        <Button x:Name="NavPerformance" Style="{StaticResource NavButton}" Content="Performance"/>
        <Button x:Name="NavGameBoost" Style="{StaticResource NavButton}" Content="Game Boost"/>
        <Button x:Name="NavExtreme" Style="{StaticResource NavButton}" Content="Extreme Debloat"/>
        <Button x:Name="NavHardware" Style="{StaticResource NavButton}" Content="Hardware"/>
        <Button x:Name="NavHealth" Style="{StaticResource NavButton}" Content="Health Check"/>
        <Button x:Name="NavLog" Style="{StaticResource NavButton}" Content="Log"/>
        <Button x:Name="BtnRestore" Style="{StaticResource GhostButton}" Content="Create Restore Point" Margin="0,24,0,0" HorizontalAlignment="Stretch"/>
        <TextBlock x:Name="LblAdmin" Text="Running as Administrator" FontSize="11" Foreground="#22C55E" Margin="4,14,0,0" TextWrapping="Wrap"/>
      </StackPanel>
    </Border>

    <!-- Content -->
    <Grid Grid.Column="1" Margin="20,16,20,12">
      <Grid.RowDefinitions>
        <RowDefinition Height="*"/>
        <RowDefinition Height="Auto"/>
      </Grid.RowDefinitions>

      <!-- Home -->
      <StackPanel x:Name="PanelHome" Grid.Row="0">
        <TextBlock Text="Your system, streamlined." FontSize="26" FontWeight="Bold" Foreground="White"/>
        <TextBlock Text="Remove bloatware, apply performance tweaks, and install your apps — all in one place." FontSize="13" Foreground="#9A9AB0" Margin="0,8,0,16" TextWrapping="Wrap"/>
        <TextBlock Text="How to use it:  1. Create Restore Point   2. Click One-Click Optimise   3. Check the Before → After numbers below — Undo if you don't like it." FontSize="12" Foreground="#C9C9DA" Margin="0,0,0,16" TextWrapping="Wrap"/>
        <Border Background="#232336" CornerRadius="10" Padding="18,14,18,14" Margin="0,0,0,12">
          <Grid>
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>
            <StackPanel Grid.Column="0">
              <TextBlock Text="Free RAM" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="LblDashRAM" Text="— GB" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <StackPanel Grid.Column="1">
              <TextBlock Text="CPU" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="LblDashCPU" Text="—%" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <StackPanel Grid.Column="2">
              <TextBlock Text="Processes" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="LblDashProc" Text="—" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <StackPanel Grid.Column="3">
              <TextBlock Text="C: free" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="LblDashDisk" Text="— GB" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
          </Grid>
        </Border>
        <Border Background="#2A1F3D" CornerRadius="10" Padding="18,14,18,14" Margin="0,0,0,12">
          <StackPanel>
            <TextBlock Text="One-Click Optimise — the fast, safe version" FontSize="14" FontWeight="SemiBold" Foreground="White"/>
            <TextBlock Text="Power plan, Game Mode, RAM trim, temp cleanup. No Defender, Update or Firewall change. No service disabled." FontSize="12" Foreground="#C9C9DA" Margin="0,4,0,10" TextWrapping="Wrap"/>
            <StackPanel Orientation="Horizontal">
              <Button x:Name="BtnOneClick" Style="{StaticResource AccentButton}" Content="One-Click Optimise" ToolTip="Runs the safe high-impact steps only: power plan, Game Mode, RAM trim, temp cleanup. No Defender / Update / Firewall changes."/>
              <Button x:Name="BtnDashRefresh" Style="{StaticResource GhostButton}" Content="Refresh Numbers"/>
            </StackPanel>
            <ProgressBar x:Name="PbOneClick" Height="10" Minimum="0" Maximum="100" Value="0" Margin="0,12,0,6" Background="#232336" Foreground="#8B5CF6"/>
            <TextBlock x:Name="LblDashStep" Text="Ready." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap"/>
            <TextBlock x:Name="LblOneClick" Text="" FontSize="13" Foreground="#22C55E" Margin="0,6,0,0" TextWrapping="Wrap"/>
            <TextBlock x:Name="LblHomeRT" Text="Real-Time Boost: off — open Game Boost to start it." FontSize="12" Foreground="#9A9AB0" Margin="0,6,0,0" TextWrapping="Wrap"/>
          </StackPanel>
        </Border>
        <Border Background="#232336" CornerRadius="10" Padding="18,14,18,14" Margin="0,0,0,12">
          <Grid>
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <StackPanel Grid.Column="0">
              <TextBlock Text="Debloat" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="HomeDebloatCount" Text="23 apps selected for removal" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <Button x:Name="BtnHomeDebloat" Style="{StaticResource GhostButton}" Content="Open" Grid.Column="1" Margin="0,0,0,0"/>
          </Grid>
        </Border>
        <Border Background="#232336" CornerRadius="10" Padding="18,14,18,14" Margin="0,0,0,12">
          <Grid>
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <StackPanel Grid.Column="0">
              <TextBlock Text="Tweaks" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="HomeTweaksCount" Text="27 tweaks selected" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <Button x:Name="BtnHomeTweaks" Style="{StaticResource GhostButton}" Content="Open" Grid.Column="1" Margin="0,0,0,0"/>
          </Grid>
        </Border>
        <Border Background="#232336" CornerRadius="10" Padding="18,14,18,14" Margin="0,0,0,12">
          <Grid>
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <StackPanel Grid.Column="0">
              <TextBlock Text="Privacy" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="HomePrivacyCount" Text="35 privacy settings selected" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <Button x:Name="BtnHomePrivacy" Style="{StaticResource GhostButton}" Content="Open" Grid.Column="1" Margin="0,0,0,0"/>
          </Grid>
        </Border>
        <Border Background="#232336" CornerRadius="10" Padding="18,14,18,14" Margin="0,0,0,20">
          <Grid>
            <Grid.ColumnDefinitions>
              <ColumnDefinition Width="*"/>
              <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <StackPanel Grid.Column="0">
              <TextBlock Text="Install" FontSize="12" Foreground="#9A9AB0"/>
              <TextBlock x:Name="HomeInstallCount" Text="4 apps selected to install" FontSize="16" FontWeight="SemiBold" Foreground="White" Margin="0,2,0,0"/>
            </StackPanel>
            <Button x:Name="BtnHomeInstall" Style="{StaticResource GhostButton}" Content="Open" Grid.Column="1" Margin="0,0,0,0"/>
          </Grid>
        </Border>
        <StackPanel Orientation="Horizontal">
          <Button x:Name="BtnHomeRestore" Style="{StaticResource AccentButton}" Content="Create Restore Point" HorizontalAlignment="Left"/>
          <Button x:Name="BtnHomeUndo" Style="{StaticResource GhostButton}" Content="Undo Last Changes" HorizontalAlignment="Left"/>
        </StackPanel>
        <TextBlock Text="Make a restore point before you change anything. Undo restores the last backup WinSlim saved." FontSize="12" Foreground="#9A9AB0" Margin="0,10,0,0" TextWrapping="Wrap"/>
        <TextBlock x:Name="LblUndo" Text="No backup yet — Undo appears after your first run." FontSize="12" Foreground="#9A9AB0" Margin="0,6,0,0" TextWrapping="Wrap"/>
      </StackPanel>

      <!-- Debloat -->
      <Grid x:Name="PanelDebloat" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Debloat — remove preinstalled apps" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="Xbox, Mail and Clipchamp are off by default. Removed apps can be reinstalled from the Store." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto">
          <StackPanel x:Name="ListDebloat" Margin="0,0,8,0"/>
        </ScrollViewer>
        <StackPanel Grid.Row="2" Orientation="Horizontal" Margin="0,12,0,0">
          <Button x:Name="BtnDebloatSafe" Style="{StaticResource GhostButton}" Content="Select Safe"/>
          <Button x:Name="BtnDebloatAll" Style="{StaticResource GhostButton}" Content="Select All"/>
          <Button x:Name="BtnDebloatNone" Style="{StaticResource GhostButton}" Content="Clear"/>
          <Button x:Name="BtnDebloatPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
          <Button x:Name="BtnDebloatRun" Style="{StaticResource DangerButton}" Content="Remove Selected"/>
        </StackPanel>
      </Grid>

      <!-- Tweaks -->
      <Grid x:Name="PanelTweaks" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Tweaks — performance and privacy" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="Flip a switch to turn a tweak on. Most changes need a restart to take effect." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto">
          <StackPanel x:Name="ListTweaks" Margin="0,0,8,0"/>
        </ScrollViewer>
        <StackPanel Grid.Row="2" Orientation="Horizontal" Margin="0,12,0,0">
          <Button x:Name="BtnTweaksAll" Style="{StaticResource GhostButton}" Content="Select All"/>
          <Button x:Name="BtnTweaksNone" Style="{StaticResource GhostButton}" Content="Clear"/>
          <Button x:Name="BtnTweaksPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
          <Button x:Name="BtnTweaksRun" Style="{StaticResource AccentButton}" Content="Apply Selected"/>
        </StackPanel>
      </Grid>

      <!-- Privacy -->
      <Grid x:Name="PanelPrivacy" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Privacy — permissions, Windows &amp; Edge" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="O&amp;O-style privacy settings, grouped by area. Flip a switch to turn a setting on. Most changes need a restart to take effect." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto">
          <StackPanel x:Name="ListPrivacy" Margin="0,0,8,0"/>
        </ScrollViewer>
        <StackPanel Grid.Row="2" Orientation="Horizontal" Margin="0,12,0,0">
          <Button x:Name="BtnPrivacyAll" Style="{StaticResource GhostButton}" Content="Select All"/>
          <Button x:Name="BtnPrivacyNone" Style="{StaticResource GhostButton}" Content="Clear"/>
          <Button x:Name="BtnPrivacyPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
          <Button x:Name="BtnPrivacyRun" Style="{StaticResource AccentButton}" Content="Apply Selected"/>
        </StackPanel>
      </Grid>

      <!-- Install -->
      <Grid x:Name="PanelInstall" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Install — your apps, with winget" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="Installs the apps you pick using winget. Needs the App Installer from the Store on Windows 10." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto">
          <StackPanel x:Name="ListInstall" Margin="0,0,8,0"/>
        </ScrollViewer>
        <StackPanel Grid.Row="2" Orientation="Horizontal" Margin="0,12,0,0">
          <Button x:Name="BtnInstallAll" Style="{StaticResource GhostButton}" Content="Select All"/>
          <Button x:Name="BtnInstallNone" Style="{StaticResource GhostButton}" Content="Clear"/>
          <Button x:Name="BtnInstallPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
          <Button x:Name="BtnInstallRun" Style="{StaticResource AccentButton}" Content="Install Selected"/>
        </StackPanel>
      </Grid>

      <!-- Discord -->
      <Grid x:Name="PanelDiscord" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <StackPanel Grid.Row="0" Margin="0,0,0,12">
          <TextBlock Text="Discord — RAM saver" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
          <TextBlock Text="Discord is a browser in disguise (Electron), so it will never be tiny — but these fixes trim the fat: no GPU process, no stale cache, no autostart. Restarting Discord also clears the memory it leaks over time." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap"/>
          <TextBlock x:Name="LblDiscordRam" Text="Discord RAM: —" FontSize="14" FontWeight="SemiBold" Foreground="White" Margin="0,10,0,0"/>
        </StackPanel>
        <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto">
          <StackPanel x:Name="ListDiscord" Margin="0,0,8,0"/>
        </ScrollViewer>
        <StackPanel Grid.Row="2" Margin="0,12,0,0">
          <StackPanel Orientation="Horizontal">
            <Button x:Name="BtnDiscordAll" Style="{StaticResource GhostButton}" Content="Select All"/>
            <Button x:Name="BtnDiscordNone" Style="{StaticResource GhostButton}" Content="Clear"/>
            <Button x:Name="BtnDiscordPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
            <Button x:Name="BtnDiscordRun" Style="{StaticResource AccentButton}" Content="Apply Selected"/>
          </StackPanel>
          <StackPanel Orientation="Horizontal" Margin="0,10,0,0">
            <Button x:Name="BtnDiscordRestart" Style="{StaticResource GhostButton}" Content="Restart Discord"/>
            <Button x:Name="BtnDiscordRefresh" Style="{StaticResource GhostButton}" Content="Refresh RAM Reading"/>
          </StackPanel>
          <TextBlock Text="Also flip these inside Discord itself (they are account settings, not a file WinSlim can edit): Game Overlay off (Settings → Game Overlay), GIF autoplay off + animated emoji off + Reduced Motion on (Settings → Accessibility), unnecessary notifications off (Settings → Notifications), activity sharing off (Settings → Activity Privacy), Developer Mode off if unused (Settings → Advanced). Hardware Acceleration: try it OFF, then ON, and keep whichever uses less RAM in Task Manager." FontSize="12" Foreground="#9A9AB0" Margin="0,12,0,0" TextWrapping="Wrap"/>
        </StackPanel>
      </Grid>

      <!-- Updates -->
      <Grid x:Name="PanelUpdates" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <StackPanel Grid.Row="0" Margin="0,0,0,12">
          <TextBlock Text="Windows Update Profiles" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
          <TextBlock Text="Choose how Windows receives updates. Each profile replaces the Windows Update settings managed by WinSlim." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap"/>
        </StackPanel>
        <Grid Grid.Row="1">
          <Grid.ColumnDefinitions>
            <ColumnDefinition Width="*"/>
            <ColumnDefinition Width="*"/>
            <ColumnDefinition Width="*"/>
          </Grid.ColumnDefinitions>
          <!-- Recommended -->
          <Border Grid.Column="0" Background="#232336" CornerRadius="10" BorderBrush="#22C55E" BorderThickness="1" Padding="16" Margin="0,0,6,0">
            <Grid>
              <Grid.RowDefinitions>
                <RowDefinition Height="Auto"/>
                <RowDefinition Height="*"/>
                <RowDefinition Height="Auto"/>
              </Grid.RowDefinitions>
              <StackPanel Grid.Row="0">
                <TextBlock Text="Recommended" FontSize="16" FontWeight="SemiBold" Foreground="White"/>
                <TextBlock Text="Balanced security and stability" FontSize="12" Foreground="#C9C9DA" Margin="0,4,0,10"/>
                <TextBlock Text="–  Defers feature updates for 365 days" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Defers quality updates for 4 days" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Excludes drivers from quality updates" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Notifies when downloaded updates are ready to install" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,10"/>
                <TextBlock Text="Available on Windows Pro, Enterprise, and Education editions." FontSize="12" Foreground="#9A9AB0" FontStyle="Italic" TextWrapping="Wrap"/>
              </StackPanel>
              <Button x:Name="BtnUpdatesRecommended" Grid.Row="2" Style="{StaticResource AccentButton}" Content="Apply Recommended" HorizontalAlignment="Center" Margin="0,14,0,0"/>
            </Grid>
          </Border>
          <!-- Windows Default -->
          <Border Grid.Column="1" Background="#232336" CornerRadius="10" Padding="16" Margin="6,0,6,0">
            <Grid>
              <Grid.RowDefinitions>
                <RowDefinition Height="Auto"/>
                <RowDefinition Height="*"/>
                <RowDefinition Height="Auto"/>
              </Grid.RowDefinitions>
              <StackPanel Grid.Row="0">
                <TextBlock Text="Windows Default" FontSize="16" FontWeight="SemiBold" Foreground="White"/>
                <TextBlock Text="Return control to Windows" FontSize="12" Foreground="#C9C9DA" Margin="0,4,0,10"/>
                <TextBlock Text="–  Removes Windows Update policies applied by WinSlim" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Restores update service startup settings" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Re-enables update scheduled tasks" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,10"/>
                <TextBlock Text="Use this to undo the Recommended or Disable profile." FontSize="12" Foreground="#9A9AB0" FontStyle="Italic" TextWrapping="Wrap"/>
              </StackPanel>
              <Button x:Name="BtnUpdatesDefault" Grid.Row="2" Style="{StaticResource GhostButton}" Content="Restore Defaults" HorizontalAlignment="Center" Margin="0,14,0,0"/>
            </Grid>
          </Border>
          <!-- Disable Updates -->
          <Border Grid.Column="2" Background="#232336" CornerRadius="10" Padding="16" Margin="6,0,0,0">
            <Grid>
              <Grid.RowDefinitions>
                <RowDefinition Height="Auto"/>
                <RowDefinition Height="*"/>
                <RowDefinition Height="Auto"/>
              </Grid.RowDefinitions>
              <StackPanel Grid.Row="0">
                <TextBlock Text="Disable Updates" FontSize="16" FontWeight="SemiBold" Foreground="#EF4444"/>
                <TextBlock Text="Advanced use only" FontSize="12" FontWeight="SemiBold" Foreground="#EF4444" Margin="0,4,0,10"/>
                <TextBlock Text="–  Disables automatic update policy" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Stops update services and scheduled tasks" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,4"/>
                <TextBlock Text="–  Clears downloaded update files" FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,10"/>
                <TextBlock Text="Security updates will not be installed while this profile is active." FontSize="12" Foreground="#EF4444" FontStyle="Italic" TextWrapping="Wrap"/>
              </StackPanel>
              <Button x:Name="BtnUpdatesDisable" Grid.Row="2" Style="{StaticResource DangerButton}" Content="Disable Updates" HorizontalAlignment="Center" Margin="0,14,0,0"/>
            </Grid>
          </Border>
        </Grid>
        <StackPanel Grid.Row="2" Margin="0,12,0,0">
          <StackPanel Orientation="Horizontal">
            <Button x:Name="BtnUpdatesPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
          </StackPanel>
          <Border Background="#232336" CornerRadius="10" Padding="14" Margin="0,12,0,0">
            <TextBlock Text="Changes apply system-wide. Restart Windows after switching profiles. Use Restore Defaults to undo WinSlim update policies." FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" HorizontalAlignment="Center"/>
          </Border>
          <TextBlock x:Name="LblUpdatesStatus" Text="Current: —" FontSize="12" Foreground="#C9C9DA" Margin="0,12,0,0" TextWrapping="Wrap"/>
        </StackPanel>
      </Grid>

      <!-- Performance -->
      <Grid x:Name="PanelPerformance" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Performance — before and after, live" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="Live graphs update every second, only while this page is open. Take a Before snapshot, run Debloat / Tweaks, then take an After snapshot." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
          <Button x:Name="BtnPerfBefore" Style="{StaticResource GhostButton}" Content="Take Before Snapshot"/>
          <Button x:Name="BtnPerfAfter" Style="{StaticResource GhostButton}" Content="Take After Snapshot"/>
          <Button x:Name="BtnPerfLive" Style="{StaticResource AccentButton}" Content="Start Live"/>
          <Button x:Name="BtnPerfClear" Style="{StaticResource GhostButton}" Content="Clear"/>
        </StackPanel>
        <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
          <StackPanel Margin="0,0,8,0">
            <TextBlock Text="CPU — % Processor Time" FontSize="13" FontWeight="SemiBold" Foreground="White"/>
            <TextBlock x:Name="LblPerfCPU" Text="CPU: —" FontSize="12" Foreground="#9A9AB0" Margin="0,2,0,4"/>
            <Border Background="#232336" CornerRadius="8" Padding="6" Margin="0,0,0,12"><Canvas x:Name="CanvasCPU" Height="80" Background="Transparent"/></Border>
            <TextBlock Text="RAM — % used (Memory)" FontSize="13" FontWeight="SemiBold" Foreground="White"/>
            <TextBlock x:Name="LblPerfRAM" Text="RAM: —" FontSize="12" Foreground="#9A9AB0" Margin="0,2,0,4"/>
            <Border Background="#232336" CornerRadius="8" Padding="6" Margin="0,0,0,12"><Canvas x:Name="CanvasRAM" Height="80" Background="Transparent"/></Border>
            <TextBlock Text="GPU — % utilisation" FontSize="13" FontWeight="SemiBold" Foreground="White"/>
            <TextBlock x:Name="LblPerfGPU" Text="GPU: —" FontSize="12" Foreground="#9A9AB0" Margin="0,2,0,4"/>
            <Border Background="#232336" CornerRadius="8" Padding="6" Margin="0,0,0,12"><Canvas x:Name="CanvasGPU" Height="80" Background="Transparent"/></Border>
            <TextBlock Text="Disk — % Disk Time (system drive)" FontSize="13" FontWeight="SemiBold" Foreground="White"/>
            <TextBlock x:Name="LblPerfDisk" Text="Disk: —" FontSize="12" Foreground="#9A9AB0" Margin="0,2,0,4"/>
            <Border Background="#232336" CornerRadius="8" Padding="6" Margin="0,0,0,12"><Canvas x:Name="CanvasDisk" Height="80" Background="Transparent"/></Border>
            <TextBlock Text="Note: GPU shows N/A if the driver does not report it. This page cannot measure in-game FPS — that needs the game or MSI Afterburner." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap"/>
          </StackPanel>
        </ScrollViewer>
        <Border Grid.Row="3" Background="#232336" CornerRadius="10" Padding="14" Margin="0,12,0,0">
          <StackPanel>
            <TextBlock x:Name="LblPerfBefore" Text="Before: not taken yet — click Take Before Snapshot." FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap"/>
            <TextBlock x:Name="LblPerfAfter" Text="After: not taken yet." FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,4,0,0"/>
            <TextBlock x:Name="LblPerfDelta" Text="Difference: take both snapshots to compare." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap" Margin="0,4,0,0"/>
          </StackPanel>
        </Border>
      </Grid>

      <!-- Game Boost -->
      <Grid x:Name="PanelGameBoost" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Game Boost — more FPS, smoother game" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="PreGame before you play, QuickBoost mid-game, Real-Time Boost while you play, Restore after. No resident app, no Realtime priority, nothing is killed." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
          <Button x:Name="BtnBoostPreGame" Style="{StaticResource AccentButton}" Content="PreGame — Boost Before Playing"/>
          <Button x:Name="BtnBoostQuick" Style="{StaticResource AccentButton}" Content="QuickBoost"/>
          <Button x:Name="BtnBoostRestore" Style="{StaticResource GhostButton}" Content="Restore"/>
        </StackPanel>
        <StackPanel Grid.Row="2" Margin="0,0,0,12">
          <TextBlock x:Name="LblBoostStatus" Text="Ready. Pick your game apps below, then PreGame." FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap"/>
          <TextBlock x:Name="LblBoostRAM" Text="Free RAM: —" FontSize="12" Foreground="#9A9AB0" Margin="0,4,0,0"/>
        </StackPanel>
        <ScrollViewer Grid.Row="3" VerticalScrollBarVisibility="Auto">
          <StackPanel Margin="0,0,8,0">
            <TextBlock Text="Boost — set to High priority + CPU affinity" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <StackPanel x:Name="ListBoost" Margin="0,0,0,14"/>
            <TextBlock Text="Suspend — paused, not killed, resumed by Restore" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <StackPanel x:Name="ListSuspend" Margin="0,0,0,14"/>
            <TextBlock Text="Game Profiles — auto-detected games" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <StackPanel x:Name="ListGames" Margin="0,0,0,8"/>
            <StackPanel Orientation="Horizontal" Margin="0,0,0,8">
              <Button x:Name="BtnBoostSelected" Style="{StaticResource GhostButton}" Content="Boost Selected Game"/>
              <Button x:Name="BtnBoostAuto" Style="{StaticResource GhostButton}" Content="Start Auto Boost"/>
            </StackPanel>
            <TextBlock x:Name="LblBoostAuto" Text="Auto Boost is off. When on, it checks every 2 seconds and boosts a Boost-list game as soon as it starts — only while WinSlim is open, no resident service." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap" Margin="0,0,0,14"/>
            <TextBlock Text="Real-Time Boost — keeps the game fast while you play" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,14,0,6"/>
            <Border Background="#2A1F3D" CornerRadius="10" Padding="14" Margin="0,0,0,8">
              <StackPanel>
                <TextBlock Text="While your game is running, WinSlim watches it every 2 seconds and puts it back to High priority if anything drops it, clears standby memory on a timer, and keeps browsers suspended. When the game closes, everything is restored — priorities, core affinity, and the suspended apps. Nothing is killed, Discord is never touched." FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,10"/>
                <StackPanel Orientation="Horizontal" Margin="0,0,0,10">
                  <TextBlock Text="Clear standby memory every:" FontSize="12" Foreground="#C9C9DA" VerticalAlignment="Center" Margin="0,0,8,0"/>
                  <ComboBox x:Name="CmbRTInterval" Width="150" SelectedIndex="1">
                    <ComboBoxItem Content="Every 1 minute"/>
                    <ComboBoxItem Content="Every 5 minutes"/>
                    <ComboBoxItem Content="Every 10 minutes"/>
                  </ComboBox>
                </StackPanel>
                <StackPanel Orientation="Horizontal">
                  <Button x:Name="BtnRTBoost" Style="{StaticResource AccentButton}" Content="Start Real-Time Boost"/>
                  <Button x:Name="BtnRTPreview" Style="{StaticResource GhostButton}" Content="Preview"/>
                </StackPanel>
                <TextBlock x:Name="LblRTBoost" Text="Real-Time Boost is off." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap" Margin="0,10,0,0"/>
              </StackPanel>
            </Border>
            <TextBlock Text="Never touched: Discord, the boosted game itself, Explorer, audio and system processes. High is the ceiling — Realtime is never used, it starves audio and Windows. Standby memory is cleared only in PreGame, never mid-game." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap"/>
          </StackPanel>
        </ScrollViewer>
      </Grid>

      <!-- Extreme Debloat -->
      <Grid x:Name="PanelExtreme" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Extreme Debloat — one group at a time" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="Create a Restore Point first, apply one group, test, then do the next. Never touches Defender, Firewall, Windows Update, audio, or the page file." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
          <Button x:Name="BtnExtremeRestore" Style="{StaticResource AccentButton}" Content="1. Create Restore Point"/>
          <Button x:Name="BtnExtremeCheck" Style="{StaticResource GhostButton}" Content="Check Results (Performance)"/>
        </StackPanel>
        <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
          <StackPanel Margin="0,0,8,0">
            <TextBlock x:Name="LblExtremeStatus" Text="Ready. Start with the Restore Point above." FontSize="12" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,14"/>
            <TextBlock Text="2. Startup apps — disable at login (does not uninstall them)" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <StackPanel x:Name="ListStartup" Margin="0,0,0,8"/>
            <Button x:Name="BtnExtremeStartup" Style="{StaticResource GhostButton}" Content="Apply Startup Changes" HorizontalAlignment="Left" Margin="0,0,0,14"/>
            <TextBlock Text="3. Extra services — all OFF by default, test-first" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <StackPanel x:Name="ListExtremeServices" Margin="0,0,0,8"/>
            <Button x:Name="BtnExtremeServices" Style="{StaticResource GhostButton}" Content="Apply Service Changes" HorizontalAlignment="Left" Margin="0,0,0,14"/>
            <TextBlock Text="4. Storage cleanup" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <TextBlock x:Name="LblExtremeStorage" Text="Temp files, Recycle Bin, and Storage Sense on. Does not touch Windows, Program Files, DriverStore, or WinSxS." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <Button x:Name="BtnExtremeStorage" Style="{StaticResource GhostButton}" Content="Run Storage Cleanup" HorizontalAlignment="Left" Margin="0,0,0,14"/>
            <TextBlock Text="5. Advanced review — lists only, never deletes" FontSize="13" FontWeight="SemiBold" Foreground="White" Margin="0,0,0,6"/>
            <TextBlock x:Name="LblExtremeReview" Text="Lists third-party scheduled tasks and enabled optional Windows features in the Log, so you can review them yourself." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <Button x:Name="BtnExtremeReview" Style="{StaticResource GhostButton}" Content="List Tasks &amp; Optional Features" HorizontalAlignment="Left" Margin="0,0,0,14"/>
          </StackPanel>
        </ScrollViewer>
      </Grid>

      <!-- Hardware -->
      <Grid x:Name="PanelHardware" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Hardware — temps, VRAM, SSD and battery" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="No download, no driver install. GPU temp and VRAM come from nvidia-smi, SSD health from Windows itself. N/A means that sensor is not exposed on this PC, not an error." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
          <Button x:Name="BtnHwRefresh" Style="{StaticResource AccentButton}" Content="Refresh Now"/>
          <Button x:Name="BtnHwLive" Style="{StaticResource GhostButton}" Content="Start Live"/>
        </StackPanel>
        <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
          <StackPanel Margin="0,0,8,0">
            <TextBlock x:Name="LblHwCPU" Text="CPU: —" FontSize="13" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <TextBlock x:Name="LblHwGPU" Text="GPU: —" FontSize="13" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <TextBlock x:Name="LblHwTemp" Text="Temperature: —" FontSize="13" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <TextBlock x:Name="LblHwVRAM" Text="VRAM: —" FontSize="13" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <TextBlock x:Name="LblHwSSD" Text="SSD: —" FontSize="13" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <TextBlock x:Name="LblHwBattery" Text="Battery: —" FontSize="13" Foreground="#C9C9DA" TextWrapping="Wrap" Margin="0,0,0,8"/>
            <TextBlock x:Name="LblHwNote" Text="If CPU or GPU stays above 90 C while gaming, FPS drops are thermal throttling — clean the vents and lift the back of the laptop before changing anything else." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap" Margin="0,8,0,0"/>
          </StackPanel>
        </ScrollViewer>
      </Grid>

      <!-- Health Check -->
      <Grid x:Name="PanelHealth" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Health Check — is anything broken?" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
        <TextBlock Grid.Row="0" Text="One button checks driver, updates, SSD, Game Mode, GPU scheduling, power plan, page file, RAM and disk health. Green is good, red needs a fix. This page changes nothing." FontSize="12" Foreground="#9A9AB0" Margin="0,28,0,12" TextWrapping="Wrap"/>
        <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
          <Button x:Name="BtnHealthCheck" Style="{StaticResource AccentButton}" Content="Run Health Check"/>
          <TextBlock x:Name="LblHealthSummary" Text="Not run yet." FontSize="12" Foreground="#C9C9DA" VerticalAlignment="Center" Margin="12,0,0,0"/>
        </StackPanel>
        <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
          <StackPanel x:Name="ListHealth" Margin="0,0,8,0">
            <TextBlock Text="Click Run Health Check. Results appear here, one line per check." FontSize="12" Foreground="#9A9AB0" TextWrapping="Wrap"/>
          </StackPanel>
        </ScrollViewer>
      </Grid>

      <!-- Log -->
      <Grid x:Name="PanelLog" Grid.Row="0" Visibility="Collapsed">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
        </Grid.RowDefinitions>
        <TextBlock Grid.Row="0" Text="Log — everything WinSlim did" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,12"/>
        <TextBox x:Name="LogBox" Grid.Row="1" IsReadOnly="True" TextWrapping="Wrap" VerticalScrollBarVisibility="Auto" Background="#232336" Foreground="#C9C9DA" BorderThickness="0" Padding="12" FontFamily="Consolas" FontSize="12"/>
      </Grid>

      <!-- Status bar -->
      <TextBlock x:Name="LblStatus" Grid.Row="1" Text="Pick what you want, then click Run. Use Preview first if you are unsure." FontSize="12" Foreground="#9A9AB0" Margin="0,12,0,0" TextWrapping="Wrap"/>
    </Grid>
  </Grid>
</Window>
'@

$window = [System.Windows.Markup.XamlReader]::Parse($xaml)
$script:LogBox = $window.FindName('LogBox')

Write-Log "WinSlim started on $osName (admin: $($script:IsAdmin))"
Write-Log "log file: $($script:LogFile)"

# ---------------- code-behind ----------------
function Convert-Brush {
    param([string]$Hex)
    ([System.Windows.Media.BrushConverter]::new()).ConvertFromString($Hex)
}

function Pump-UI {
    try { $window.Dispatcher.Invoke([System.Windows.Threading.DispatcherPriority]::Background, [System.Action] {}) } catch { }
}

function New-ToggleRow {
    param([string]$Title, [string]$Detail, [bool]$Checked)
    $card = New-Object System.Windows.Controls.Border
    $card.Background = Convert-Brush '#232336'
    $card.CornerRadius = New-Object System.Windows.CornerRadius(8)
    $card.Padding = New-Object System.Windows.Thickness(14, 10, 14, 10)
    $card.Margin = New-Object System.Windows.Thickness(0, 0, 0, 8)

    $grid = New-Object System.Windows.Controls.Grid
    $grid.ColumnDefinitions.Add((New-Object System.Windows.Controls.ColumnDefinition))
    $col2 = New-Object System.Windows.Controls.ColumnDefinition
    $col2.Width = [System.Windows.GridLength]::Auto
    $grid.ColumnDefinitions.Add($col2)

    $texts = New-Object System.Windows.Controls.StackPanel
    [System.Windows.Controls.Grid]::SetColumn($texts, 0)
    $name = New-Object System.Windows.Controls.TextBlock
    $name.Text = $Title
    $name.Foreground = Convert-Brush '#FFFFFF'
    $name.FontSize = 14
    $name.FontWeight = 'SemiBold'
    [void]$texts.Children.Add($name)
    if ($Detail) {
        $sub = New-Object System.Windows.Controls.TextBlock
        $sub.Text = $Detail
        $sub.Foreground = Convert-Brush '#9A9AB0'
        $sub.FontSize = 12
        [void]$texts.Children.Add($sub)
    }
    [void]$grid.Children.Add($texts)

    $toggle = New-Object System.Windows.Controls.Primitives.ToggleButton
    $toggle.Style = $window.FindResource('SwitchToggle')
    $toggle.IsChecked = $Checked
    [System.Windows.Controls.Grid]::SetColumn($toggle, 1)
    $toggle.VerticalAlignment = 'Center'
    [void]$grid.Children.Add($toggle)

    $card.Child = $grid
    return @{ Card = $card; Toggle = $toggle }
}

function New-InstallSectionHeader {
    param([string]$Title)
    $header = New-Object System.Windows.Controls.TextBlock
    $header.Text = $Title
    $header.Foreground = Convert-Brush '#A78BFA'
    $header.FontSize = 13
    $header.FontWeight = 'SemiBold'
    $header.Margin = New-Object System.Windows.Thickness(2, 10, 0, 6)
    return $header
}

function New-GroupExpander {
    # One collapsible group for a list page. Collapsed Expander content is
    # skipped by WPF layout, so only the open group's rows are laid out on
    # each tab switch — that is what makes switching fast with 71 rows.
    # No animations, no effects: the point is less work per switch.
    param([string]$Title, [int]$Count, [bool]$Expanded)
    $exp = New-Object System.Windows.Controls.Expander
    $exp.Foreground = Convert-Brush '#EDEDF2'
    $exp.Background = Convert-Brush 'Transparent'
    $exp.BorderThickness = New-Object System.Windows.Thickness(0)
    $exp.Margin = New-Object System.Windows.Thickness(0, 0, 0, 8)
    $exp.IsExpanded = $Expanded
    $header = New-Object System.Windows.Controls.TextBlock
    $header.Text = "$Title ($Count)"
    $header.Foreground = Convert-Brush '#A78BFA'
    $header.FontSize = 14
    $header.FontWeight = 'SemiBold'
    $exp.Header = $header
    $content = New-Object System.Windows.Controls.StackPanel
    $exp.Content = $content
    return @{ Expander = $exp; Content = $content }
}
$script:DebloatToggles = @()
$script:TweakToggles = @()
$script:PrivacyToggles = @()
$script:InstallToggles = @()
$script:DiscordToggles = @()

function Update-HomeCounts {
    # v10: before a list is built (lazy-load), count from the data
    # arrays — they are the source of truth at launch.
    if ($script:DebloatToggles.Count -gt 0) { $d = @($script:DebloatToggles | Where-Object { $_.IsChecked }).Count }
    else { $d = @($script:DebloatApps | Where-Object { $_.Safe }).Count }
    if ($script:TweakToggles.Count -gt 0) { $t = @($script:TweakToggles | Where-Object { $_.IsChecked }).Count }
    else { $t = @($script:Tweaks | Where-Object { $_.Checked }).Count }
    if ($script:PrivacyToggles.Count -gt 0) { $p = @($script:PrivacyToggles | Where-Object { $_.IsChecked }).Count }
    else { $p = @($script:PrivacyTweaks | Where-Object { $_.Checked }).Count }
    if ($script:InstallToggles.Count -gt 0) { $i = @($script:InstallToggles | Where-Object { $_.IsChecked }).Count }
    else { $i = @($script:InstallApps | Where-Object { $_.Checked }).Count }
    $window.FindName('HomeDebloatCount').Text = "$d apps selected for removal"
    $window.FindName('HomeTweaksCount').Text = "$t tweaks selected"
    $window.FindName('HomePrivacyCount').Text = "$p privacy settings selected"
    $window.FindName('HomeInstallCount').Text = "$i apps selected to install"
}

# ---------------- lazy-loaded lists (v10) ----------------
# Startup optimisation: building ~100 WPF toggle rows plus the Steam /
# Epic game scan was the slowest part of launching WinSlim. Each list
# is now built the first time you open its page, not at startup.
# Show-Panel calls the right builder; the flags stop it running twice.
$script:ListsBuilt = @{ Debloat = $false; Tweaks = $false; Privacy = $false; Install = $false; Discord = $false; GameBoost = $false; Extreme = $false }

function Build-DebloatList {
    if ($script:ListsBuilt.Debloat) { return }
    $script:ListsBuilt.Debloat = $true
    $listDebloat = $window.FindName('ListDebloat')
    foreach ($app in $script:DebloatApps) {
        $row = New-ToggleRow -Title $app.Name -Detail $app.Pattern -Checked $app.Safe
        $row.Toggle.Add_Checked({ Update-HomeCounts })
        $row.Toggle.Add_Unchecked({ Update-HomeCounts })
        $script:DebloatToggles += $row.Toggle
        [void]$listDebloat.Children.Add($row.Card)
    }
}

function Build-TweaksList {
    if ($script:ListsBuilt.Tweaks) { return }
    $script:ListsBuilt.Tweaks = $true
    $listTweaks = $window.FindName('ListTweaks')
    # Group by the category prefix in each name (General = no prefix).
    # Single data-order walk: each row goes to its group's Expander, but
    # $script:TweakToggles is appended in data order, so it stays
    # index-aligned with $script:Tweaks — the Run/Preview handlers rely
    # on that, so a group must never reorder the toggles array. (Three
    # prefixes are not contiguous in the data — Power, Network and System
    # each have a straggler appended at the end by the v3.1 PR — which is
    # why the rows are grouped by walk, not by collecting per group.)
    $groupOf = @()
    $counts = @{}
    foreach ($t in $script:Tweaks) {
        $g = 'General'
        if ($t.Name -match '^([A-Za-z ]+): ') { $g = $Matches[1] }
        $groupOf += $g
        if ($counts.ContainsKey($g)) { $counts[$g]++ } else { $counts[$g] = 1 }
    }
    $expanders = [ordered]@{}
    $first = $true
    for ($i = 0; $i -lt $script:Tweaks.Count; $i++) {
        $t = $script:Tweaks[$i]
        $g = $groupOf[$i]
        if (-not $expanders.Contains($g)) {
            $expanders[$g] = New-GroupExpander -Title $g -Count $counts[$g] -Expanded $first
            $first = $false
            [void]$listTweaks.Children.Add($expanders[$g].Expander)
        }
        $title = $t.Name
        if ($g -ne 'General' -and $title.StartsWith($g + ': ')) { $title = $title.Substring($g.Length + 2) }
        $row = New-ToggleRow -Title $title -Detail '' -Checked $t.Checked
        $row.Toggle.Add_Checked({ Update-HomeCounts })
        $row.Toggle.Add_Unchecked({ Update-HomeCounts })
        $script:TweakToggles += $row.Toggle
        [void]$expanders[$g].Content.Children.Add($row.Card)
    }
}

function Build-PrivacyList {
    if ($script:ListsBuilt.Privacy) { return }
    $script:ListsBuilt.Privacy = $true
    $listPrivacy = $window.FindName('ListPrivacy')
    $privacyHeaders = @{
        'app-camera-off'    = 'App permissions'
        'spotlight-off'     = 'Windows'
        'sync-off'          = 'Sync'
        'edge-tracking-off' = 'Edge'
    }
    # Single data-order walk (see Build-TweaksList): the rows go to their
    # group's Expander, but $script:PrivacyToggles is appended in data
    # order, so it stays index-aligned with $script:PrivacyTweaks.
    $groupOf = @()
    $counts = @{}
    $current = $null
    foreach ($t in $script:PrivacyTweaks) {
        if ($privacyHeaders.ContainsKey($t.Id)) { $current = $privacyHeaders[$t.Id] }
        $groupOf += $current
        if ($counts.ContainsKey($current)) { $counts[$current]++ } else { $counts[$current] = 1 }
    }
    $expanders = [ordered]@{}
    $first = $true
    for ($i = 0; $i -lt $script:PrivacyTweaks.Count; $i++) {
        $t = $script:PrivacyTweaks[$i]
        $g = $groupOf[$i]
        if (-not $expanders.Contains($g)) {
            $expanders[$g] = New-GroupExpander -Title $g -Count $counts[$g] -Expanded $first
            $first = $false
            [void]$listPrivacy.Children.Add($expanders[$g].Expander)
        }
        $title = $t.Name
        if ($title.StartsWith($g + ': ')) { $title = $title.Substring($g.Length + 2) }
        $row = New-ToggleRow -Title $title -Detail '' -Checked $t.Checked
        $row.Toggle.Add_Checked({ Update-HomeCounts })
        $row.Toggle.Add_Unchecked({ Update-HomeCounts })
        $script:PrivacyToggles += $row.Toggle
        [void]$expanders[$g].Content.Children.Add($row.Card)
    }
}

function Build-InstallList {
    if ($script:ListsBuilt.Install) { return }
    $script:ListsBuilt.Install = $true
    $listInstall = $window.FindName('ListInstall')
    # Single data-order walk (see Build-TweaksList): the rows go to their
    # category's Expander, but $script:InstallToggles is appended in data
    # order, so it stays index-aligned with $script:InstallApps.
    $counts = @{}
    foreach ($a in $script:InstallApps) {
        if ($counts.ContainsKey($a.Category)) { $counts[$a.Category]++ } else { $counts[$a.Category] = 1 }
    }
    $expanders = [ordered]@{}
    $first = $true
    foreach ($a in $script:InstallApps) {
        $g = $a.Category
        if (-not $expanders.Contains($g)) {
            $expanders[$g] = New-GroupExpander -Title $g -Count $counts[$g] -Expanded $first
            $first = $false
            [void]$listInstall.Children.Add($expanders[$g].Expander)
        }
        $row = New-ToggleRow -Title $a.Name -Detail $a.WingetId -Checked $a.Checked
        $row.Toggle.Add_Checked({ Update-HomeCounts })
        $row.Toggle.Add_Unchecked({ Update-HomeCounts })
        $script:InstallToggles += $row.Toggle
        [void]$expanders[$g].Content.Children.Add($row.Card)
    }
}

function Build-DiscordList {
    if ($script:ListsBuilt.Discord) { return }
    $script:ListsBuilt.Discord = $true
    $listDiscord = $window.FindName('ListDiscord')
    foreach ($d in $script:DiscordTweaks) {
        $row = New-ToggleRow -Title $d.Name -Detail '' -Checked $d.Checked
        $script:DiscordToggles += $row.Toggle
        [void]$listDiscord.Children.Add($row.Card)
    }
}

function Build-GameBoostLists {
    if ($script:ListsBuilt.GameBoost) { return }
    $script:ListsBuilt.GameBoost = $true
    # Game detection runs here, not at startup, so a slow Steam / Epic
    # scan never delays the window opening.
    # v10.6: Find-InstalledGames returns an array, but PowerShell unrolls
    # it on return — 0 games found becomes $null, and .Count on $null
    # crashes the whole tool (that is what happened when she clicked
    # Game Boost: no game was detected, so the "not detected" placeholder
    # below never got reached). The @() forces a real array, empty when
    # nothing is found, so the placeholder shows instead of a crash.
    $script:GameList = @(Find-InstalledGames)
    if ($script:GameList.Count -eq 0) {
        $script:GameList = @(@{ Name = 'Free Fire Max (MSI App Player / BlueStacks) — not detected, start it once to detect'; Exe = 'HD-Player'; Path = '' })
    }
    foreach ($g in $script:GameList) {
        $row = New-ToggleRow -Title $g.Name -Detail $g.Exe -Checked ($g.Exe -eq 'HD-Player')
        $script:GameToggles += @{ Exe = $g.Exe; Toggle = $row.Toggle }
        [void]$window.FindName('ListGames').Children.Add($row.Card)
    }
    foreach ($app in $script:BoostApps) {
        $row = New-ToggleRow -Title $app.Name -Detail $app.Process -Checked $app.Checked
        $script:BoostToggles += @{ Process = $app.Process; Toggle = $row.Toggle }
        [void]$window.FindName('ListBoost').Children.Add($row.Card)
    }
    foreach ($app in $script:SuspendApps) {
        $row = New-ToggleRow -Title $app.Name -Detail $app.Process -Checked $app.Checked
        $script:SuspendToggles += @{ Process = $app.Process; Toggle = $row.Toggle }
        [void]$window.FindName('ListSuspend').Children.Add($row.Card)
    }
}

function Build-ExtremeLists {
    if ($script:ListsBuilt.Extreme) { return }
    $script:ListsBuilt.Extreme = $true
    foreach ($app in $script:StartupApps) {
        $row = New-ToggleRow -Title $app.Name -Detail $app.Pattern -Checked $app.Checked
        $script:StartupToggles += @{ Pattern = $app.Pattern; Toggle = $row.Toggle }
        [void]$window.FindName('ListStartup').Children.Add($row.Card)
    }
    foreach ($svc in $script:ExtremeServices) {
        $row = New-ToggleRow -Title $svc.Name -Detail $svc.Service -Checked $svc.Checked
        $script:ExtremeServiceToggles += @{ Service = $svc.Service; Toggle = $row.Toggle }
        [void]$window.FindName('ListExtremeServices').Children.Add($row.Card)
    }
}

# ---------------- performance (v3.2) ----------------
# Light by design: no chart library, no background service. Samples use
# CIM PerfFormatted counters (instant snapshots, no 1s Get-Counter block).
# The live timer only runs while the Performance page is open.
$script:PerfSamples = @{
    CPU  = [System.Collections.ArrayList]::new()
    RAM  = [System.Collections.ArrayList]::new()
    GPU  = [System.Collections.ArrayList]::new()
    Disk = [System.Collections.ArrayList]::new()
}
$script:PerfBefore = $null
$script:PerfAfter = $null
$script:PerfTimer = $null

function Get-PerfSample {
    $cpu = 0; $disk = 0; $gpu = -1; $ramPct = 0; $freeGB = 0; $procCount = 0
    try {
        $proc = Get-CimInstance -ClassName Win32_PerfFormattedData_PerfOS_Processor -Filter "Name='_Total'" -ErrorAction Stop
        if ($proc) { $cpu = [double]$proc.PercentProcessorTime }
    } catch { }
    try {
        $os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
        $totalKB = [double]$os.TotalVisibleMemorySize; $freeKB = [double]$os.FreePhysicalMemory
        if ($totalKB -gt 0) { $ramPct = ($totalKB - $freeKB) / $totalKB * 100 }
        $freeGB = $freeKB / 1024 / 1024
        $procCount = [int]$os.NumberOfProcesses
    } catch { }
    try {
        $d = Get-CimInstance -ClassName Win32_PerfFormattedData_PerfDisk_PhysicalDisk -Filter "Name='_Total'" -ErrorAction Stop
        if ($d) { $disk = [double]$d.PercentDiskTime }
    } catch { }
    try {
        $g = Get-CimInstance -ClassName Win32_PerfFormattedData_GPUPerformanceCounters_GPUEngine -ErrorAction Stop |
            Where-Object { $_.Name -like '*engtype_3D*' }
        if ($g) {
            $gpu = [double](($g | Measure-Object -Property UtilizationPercentage -Sum).Sum)
            if ($gpu -gt 100) { $gpu = 100 }
        }
    } catch { $gpu = -1 }
    return @{
        CPU = [math]::Round($cpu, 1); RAM = [math]::Round($ramPct, 1)
        FreeRAMGB = [math]::Round($freeGB, 2); GPU = [math]::Round($gpu, 1)
        Disk = [math]::Round($disk, 1); Processes = $procCount; Time = (Get-Date)
    }
}

function Update-PerfGraph {
    param($Canvas, $Samples, [string]$Color)
    if ($null -eq $Canvas) { return }
    $w = $Canvas.ActualWidth; $h = $Canvas.ActualHeight
    if ($w -lt 10) { $w = 600 }
    if ($h -lt 10) { $h = 80 }
    $Canvas.Children.Clear()
    $mid = New-Object System.Windows.Shapes.Line
    $mid.X1 = 0; $mid.X2 = $w; $mid.Y1 = $h / 2; $mid.Y2 = $h / 2
    $mid.Stroke = Convert-Brush '#3A3A4D'; $mid.StrokeThickness = 1
    [void]$Canvas.Children.Add($mid)
    if ($Samples.Count -lt 2) { return }
    $pts = New-Object System.Windows.Media.PointCollection
    for ($i = 0; $i -lt $Samples.Count; $i++) {
        $v = [double]$Samples[$i]
        if ($v -lt 0) { $v = 0 }
        if ($v -gt 100) { $v = 100 }
        $x = $i / 59 * $w
        $y = $h - ($v / 100 * $h)
        [void]$pts.Add((New-Object System.Windows.Point($x, $y)))
    }
    $line = New-Object System.Windows.Shapes.Polyline
    $line.Points = $pts; $line.Stroke = Convert-Brush $Color; $line.StrokeThickness = 2
    [void]$Canvas.Children.Add($line)
}

function Invoke-PerfTick {
    # v10.5: this runs on a 1s timer — one bad sample used to kill the
    # whole tool (her v10.3/v10.4 crash, a 'Count' property error on a
    # timer tick). A failed tick now logs its exact line and retries
    # next second instead of crashing.
    try {
    $s = Get-PerfSample
    foreach ($k in @('CPU', 'RAM', 'GPU', 'Disk')) {
        [void]$script:PerfSamples[$k].Add($s[$k])
        if ($script:PerfSamples[$k].Count -gt 60) { $script:PerfSamples[$k].RemoveAt(0) }
    }
    $window.FindName('LblPerfCPU').Text = "CPU: $($s.CPU)%"
    $window.FindName('LblPerfRAM').Text = "RAM: $($s.RAM)% used, $($s.FreeRAMGB) GB free"
    $gpuText = if ($s.GPU -lt 0) { 'N/A (driver did not report GPU)' } else { "$($s.GPU)%" }
    $window.FindName('LblPerfGPU').Text = "GPU: $gpuText"
    $window.FindName('LblPerfDisk').Text = "Disk: $($s.Disk)%"
    Update-PerfGraph -Canvas $window.FindName('CanvasCPU') -Samples $script:PerfSamples.CPU -Color '#8B5CF6'
    Update-PerfGraph -Canvas $window.FindName('CanvasRAM') -Samples $script:PerfSamples.RAM -Color '#00F7FF'
    Update-PerfGraph -Canvas $window.FindName('CanvasGPU') -Samples $script:PerfSamples.GPU -Color '#22C55E'
    Update-PerfGraph -Canvas $window.FindName('CanvasDisk') -Samples $script:PerfSamples.Disk -Color '#F59E0B'
    } catch {
        Write-Log "performance tick failed (retrying next second): $($_.Exception.Message) at line $($_.InvocationInfo.ScriptLineNumber)" 'WARN'
    }
}

function New-PerfSnapshot {
    # Average the last 5 live samples if we have them — a single instant is noisy.
    if ($script:PerfSamples.CPU.Count -ge 5) {
        $cpu = ($script:PerfSamples.CPU | Select-Object -Last 5 | Measure-Object -Average).Average
        $ram = ($script:PerfSamples.RAM | Select-Object -Last 5 | Measure-Object -Average).Average
        $gpuVals = @($script:PerfSamples.GPU | Select-Object -Last 5 | Where-Object { $_ -ge 0 })
        $gpu = if ($gpuVals.Count -gt 0) { ($gpuVals | Measure-Object -Average).Average } else { -1 }
        $disk = ($script:PerfSamples.Disk | Select-Object -Last 5 | Measure-Object -Average).Average
        $s = Get-PerfSample
        return @{
            CPU = [math]::Round($cpu, 1); RAM = [math]::Round($ram, 1)
            FreeRAMGB = $s.FreeRAMGB; GPU = [math]::Round($gpu, 1)
            Disk = [math]::Round($disk, 1); Processes = $s.Processes; Time = (Get-Date)
        }
    }
    return (Get-PerfSample)
}

function Format-PerfSnapshot {
    param($Snap, [string]$Label)
    if ($null -eq $Snap) { return "$Label not taken yet." }
    $gpuText = if ($Snap.GPU -lt 0) { 'N/A' } else { "$($Snap.GPU)%" }
    return "$Label ($($Snap.Time.ToString('HH:mm:ss'))): CPU $($Snap.CPU)% | RAM $($Snap.RAM)% used, $($Snap.FreeRAMGB) GB free | GPU $gpuText | Disk $($Snap.Disk)% | Processes $($Snap.Processes)"
}

function Show-PerfComparison {
    if ($null -eq $script:PerfBefore -or $null -eq $script:PerfAfter) { return }
    $b = $script:PerfBefore; $a = $script:PerfAfter
    $cpuD = [math]::Round($a.CPU - $b.CPU, 1)
    $ramD = [math]::Round($a.RAM - $b.RAM, 1)
    $freeD = [math]::Round($a.FreeRAMGB - $b.FreeRAMGB, 2)
    $diskD = [math]::Round($a.Disk - $b.Disk, 1)
    $procD = $a.Processes - $b.Processes
    $gpuD = if ($a.GPU -lt 0 -or $b.GPU -lt 0) { 'N/A' } else { "$([math]::Round($a.GPU - $b.GPU, 1))%" }
    $window.FindName('LblPerfDelta').Text = "Difference (After - Before): CPU ${cpuD}% | RAM ${ramD}% | Free RAM ${freeD} GB | GPU $gpuD | Disk ${diskD}% | Processes $procD  — lower CPU / RAM / Disk and more free RAM is better."
    Write-Log "performance comparison: $($window.FindName('LblPerfDelta').Text)"
}

# ---------------- game boost (v3.3) ----------------
# No resident service. Boost runs only when you click it.
# Never suspend or lower: Discord, the boosted game, Explorer, audio,
# or any system process. High is the ceiling — never Realtime.
$script:BoostApps = @(
    @{ Name = 'MSI App Player / BlueStacks — HD-Player.exe'; Process = 'HD-Player'; Checked = $true }
    @{ Name = 'BlueStacks — Bluestacks.exe'; Process = 'Bluestacks'; Checked = $false }
    @{ Name = 'Steam games — steam.exe'; Process = 'steam'; Checked = $false }
    @{ Name = 'Epic Games — EpicGamesLauncher.exe'; Process = 'EpicGamesLauncher'; Checked = $false }
    @{ Name = 'Minecraft / Java games — javaw.exe'; Process = 'javaw'; Checked = $false }
)
$script:SuspendApps = @(
    @{ Name = 'Google Chrome'; Process = 'chrome'; Checked = $true }
    @{ Name = 'Microsoft Edge'; Process = 'msedge'; Checked = $true }
    @{ Name = 'Mozilla Firefox'; Process = 'firefox'; Checked = $true }
    @{ Name = 'OneDrive'; Process = 'OneDrive'; Checked = $true }
    @{ Name = 'Spotify'; Process = 'Spotify'; Checked = $false }
    @{ Name = 'Microsoft Teams'; Process = 'ms-teams'; Checked = $false }
    @{ Name = 'Outlook'; Process = 'OUTLOOK'; Checked = $false }
)
$script:NeverTouchProcs = @('Discord', 'explorer', 'audiodg', 'csrss', 'smss', 'lsass', 'winlogon', 'dwm', 'SearchHost', 'StartMenuExperienceHost')
$script:BoostToggles = @()
$script:SuspendToggles = @()
$script:SuspendedProcs = @()
$script:BoostedProcs = @()
$script:NativeAvailable = $false
try {
    Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public static class WinSlimNative {
    [DllImport("ntdll.dll")] public static extern int NtSuspendProcess(IntPtr h);
    [DllImport("ntdll.dll")] public static extern int NtResumeProcess(IntPtr h);
    [DllImport("psapi.dll")] public static extern bool EmptyWorkingSet(IntPtr h);
    [DllImport("ntdll.dll")] public static extern int NtSetSystemInformation(int infoClass, ref int info, int length);
}
"@ -ErrorAction Stop
    $script:NativeAvailable = $true
} catch { $script:NativeAvailable = $false }

$script:BoostAffinityCache = 'unset'
function Get-BoostAffinity {
    # All logical CPUs except core 0 and 1 — those stay for Windows,
    # Discord and audio. Falls back to no change on 2 cores or fewer.
    # v10: cached for the session (the CIM query is slow and the answer
    # never changes while Windows runs), and computed with [long] math:
    # (1 -shl N) overflows Int32 for N >= 32 and silently returns 1,
    # which would have pinned the game to core 0 only.
    if ($script:BoostAffinityCache -ne 'unset') { return $script:BoostAffinityCache }
    try {
        $cpuCount = (Get-CimInstance -ClassName Win32_Processor -ErrorAction Stop |
            Measure-Object -Property NumberOfLogicalProcessors -Sum).Sum
        if ($cpuCount -le 2) { $script:BoostAffinityCache = $null; return $null }
        if ($cpuCount -gt 62) { $cpuCount = 62 }
        $mask = (([long]1 -shl $cpuCount) - 1) -band (-bnot [long]3)
        $script:BoostAffinityCache = [IntPtr]$mask
        return $script:BoostAffinityCache
    } catch { $script:BoostAffinityCache = $null; return $null }
}

function Clear-StandbyMemory {
    if (-not $script:NativeAvailable) { return $false }
    try {
        $cmd = 4  # MemoryPurgeStandbyList
        $r = [WinSlimNative]::NtSetSystemInformation(80, [ref]$cmd, 4)
        return ($r -eq 0)
    } catch { return $false }
}

function Trim-WorkingSets {
    param([string[]]$SkipProcs)
    $trimmed = 0
    foreach ($proc in Get-Process -ErrorAction SilentlyContinue) {
        if ($SkipProcs -contains $proc.ProcessName) { continue }
        if ($script:NeverTouchProcs -contains $proc.ProcessName) { continue }
        if ($proc.Id -eq $PID) { continue }  # v10: never trim WinSlim itself
        try {
            if ($script:NativeAvailable) {
                if ([WinSlimNative]::EmptyWorkingSet($proc.Handle)) { $trimmed++ }
            }
        } catch { }
    }
    return $trimmed
}

function Invoke-GameBoost {
    param([ValidateSet('PreGame', 'QuickBoost')][string]$Mode)
    $start = Get-Date
    $before = Get-PerfSample
    # Read the checked state from the toggle controls themselves, not from
    # the loop variable — a scriptblock would capture the last item only.
    $boostNames = @($script:BoostToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Process })
    $suspendNames = @($script:SuspendToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Process })
    $affinity = Get-BoostAffinity

    if ($Mode -eq 'PreGame') {
        # Power plan: Ultimate Performance (standard GUID), fallback if missing.
        # v10: back the current plan up first — v9 changed the plan here
        # with no backup, so Undo could never restore it.
        try {
            $schemeOut = & powercfg /getactivescheme 2>$null
            if ($schemeOut -match '([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})') {
                Add-MiscBackup @{ Kind = 'PowerPlan'; Scheme = $Matches[1] }
            }
        } catch { }
        $LASTEXITCODE = 0  # v10: clear any stale exit code before testing it
        & powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null
        if ($LASTEXITCODE -eq 0) { Write-Log 'game boost: power plan set to Ultimate Performance' } else { Write-Log 'game boost: Ultimate Performance plan not available, kept current plan' }
        if (Clear-StandbyMemory) { Write-Log 'game boost: standby memory cleared' } else { Write-Log 'game boost: standby clear not available, skipped' }
    }

    $trimmed = Trim-WorkingSets -SkipProcs ($boostNames + $suspendNames)
    Write-Log "game boost: trimmed working sets for $trimmed processes"

    # Suspend chosen background apps — never the game, never Discord.
    $suspended = 0
    foreach ($name in $suspendNames) {
        if ($boostNames -contains $name) { continue }
        if ($script:NeverTouchProcs -contains $name) { continue }
        foreach ($proc in (Get-Process -Name $name -ErrorAction SilentlyContinue)) {
            try {
                if ($script:NativeAvailable -and [WinSlimNative]::NtSuspendProcess($proc.Handle) -eq 0) {
                    if (-not ($script:SuspendedProcs | Where-Object { $_.Id -eq $proc.Id })) {
                        $script:SuspendedProcs += @{ Id = $proc.Id; Name = $proc.ProcessName }
                    }
                    $suspended++
                }
            } catch { }
        }
    }
    Write-Log "game boost: suspended $suspended background processes"

    # Boost the game: High priority + affinity, never Realtime.
    $boosted = 0
    foreach ($name in $boostNames) {
        foreach ($proc in (Get-Process -Name $name -ErrorAction SilentlyContinue)) {
            try {
                # v10: record the original priority AND affinity once, and
                # never record the same process twice (double-clicking
                # PreGame used to stack duplicate entries). Restore puts
                # both back — v9 only restored priority, so the game kept
                # the restricted core mask forever.
                if (-not ($script:BoostedProcs | Where-Object { $_.Id -eq $proc.Id })) {
                    $origAff = $null
                    try { $origAff = $proc.ProcessorAffinity } catch { }
                    $script:BoostedProcs += @{ Id = $proc.Id; Name = $proc.ProcessName; Priority = $proc.PriorityClass; Affinity = $origAff }
                }
                $proc.PriorityClass = 'High'
                if ($null -ne $affinity) { $proc.ProcessorAffinity = $affinity }
                $boosted++
            } catch {
                Write-Log "game boost: could not boost $($proc.ProcessName) ($($proc.Id)): $($_.Exception.Message)"
            }
        }
    }
    Write-Log "game boost: boosted $boosted game processes to High priority"

    $after = Get-PerfSample
    $elapsed = [math]::Round(((Get-Date) - $start).TotalSeconds, 2)
    $freeDelta = [math]::Round($after.FreeRAMGB - $before.FreeRAMGB, 2)
    $status = "$Mode done in ${elapsed}s. Boosted $boosted game processes, suspended $suspended background apps, trimmed $trimmed. Free RAM $($before.FreeRAMGB) GB -> $($after.FreeRAMGB) GB ($freeDelta GB)."
    $window.FindName('LblBoostStatus').Text = $status
    $window.FindName('LblBoostRAM').Text = "Free RAM: $($after.FreeRAMGB) GB"
    $statusLabel.Text = $status
    Write-Log "game boost: $status"
}

function Restore-GameBoost {
    $resumed = 0
    foreach ($entry in $script:SuspendedProcs) {
        try {
            $proc = Get-Process -Id $entry.Id -ErrorAction Stop
            if ($script:NativeAvailable -and [WinSlimNative]::NtResumeProcess($proc.Handle) -eq 0) { $resumed++ }
        } catch { }
    }
    $script:SuspendedProcs = @()
    $restored = 0
    foreach ($entry in $script:BoostedProcs) {
        try {
            $proc = Get-Process -Id $entry.Id -ErrorAction Stop
            $proc.PriorityClass = $entry.Priority
            if ($null -ne $entry.Affinity) {
                try { $proc.ProcessorAffinity = $entry.Affinity } catch { }
            }
            $restored++
        } catch { }
    }
    $script:BoostedProcs = @()
    # v10: Auto Boost remembers boosted PIDs so it does not re-boost
    # them. Clear that too, or it would never boost the same game again
    # after a Restore.
    $script:AutoBoosted = @()
    # v10: Real-Time Boost manages the same processes — stop it first so
    # the two do not fight over priorities.
    if ($script:RTBoost.Active) { Stop-RealTimeBoost -Reason 'Restore clicked' }
    $s = Get-PerfSample
    $status = "Restored. Resumed $resumed suspended processes, restored $restored game processes to their old priority. Free RAM: $($s.FreeRAMGB) GB."
    $window.FindName('LblBoostStatus').Text = $status
    $window.FindName('LblBoostRAM').Text = "Free RAM: $($s.FreeRAMGB) GB"
    $statusLabel.Text = $status
    Write-Log "game boost: $status"
}

# ---------------- extreme debloat (v3.4) ----------------
# One group at a time, Restore Point first. Never touches Defender,
# Firewall, Windows Update, audio, networking, or the page file.
$script:StartupApps = @(
    @{ Name = 'Spotify'; Pattern = 'Spotify'; Checked = $true }
    @{ Name = 'Discord at startup'; Pattern = 'Discord'; Checked = $false }
    @{ Name = 'Steam'; Pattern = 'Steam'; Checked = $false }
    @{ Name = 'Epic Games Launcher'; Pattern = 'EpicGamesLauncher'; Checked = $false }
    @{ Name = 'Microsoft Teams'; Pattern = 'Teams'; Checked = $false }
    @{ Name = 'OneDrive at startup'; Pattern = 'OneDrive'; Checked = $false }
    @{ Name = 'Adobe Creative Cloud'; Pattern = 'Adobe'; Checked = $false }
)
$script:ExtremeServices = @(
    @{ Name = 'Remote Registry (keep disabled, rarely needed)'; Service = 'RemoteRegistry'; Checked = $false }
    @{ Name = 'Retail Demo Service (ordinary home PCs do not need it)'; Service = 'RetailDemo'; Checked = $false }
    @{ Name = 'Downloaded Maps Manager (only if you never use offline maps)'; Service = 'MapsBroker'; Checked = $false }
)
$script:StartupToggles = @()
$script:ExtremeServiceToggles = @()

function Disable-StartupApp {
    param([string]$Pattern)
    $disabled = 0
    # StartupApproved: 03... = disabled, 02... = enabled. Setting it is
    # what Task Manager does when you click Disable.
    $approvedPaths = @(
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run',
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run32'
    )
    $runPaths = @(
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run',
        'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run',
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\RunOnce'
    )
    foreach ($path in $runPaths) {
        try {
            $props = Get-ItemProperty -Path $path -ErrorAction Stop
            foreach ($prop in $props.PSObject.Properties) {
                if ($prop.Name -like "*$Pattern*" -or "$($prop.Value)" -like "*$Pattern*") {
                    Backup-RegValue -Path $path -Name $prop.Name
                    Write-Log "startup: disabling $($prop.Name) in $path (backed up for Undo)"
                    Remove-ItemProperty -Path $path -Name $prop.Name -ErrorAction SilentlyContinue
                    $disabled++
                }
            }
        } catch { }
    }
    foreach ($path in $approvedPaths) {
        try {
            $props = Get-ItemProperty -Path $path -ErrorAction Stop
            foreach ($prop in $props.PSObject.Properties) {
                if ($prop.Name -like "*$Pattern*") {
                    Backup-RegValue -Path $path -Name $prop.Name
                    $off = [byte[]](0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00)
                    Set-ItemProperty -Path $path -Name $prop.Name -Value $off -Type Binary -ErrorAction SilentlyContinue
                    Write-Log "startup: marked $($prop.Name) disabled in StartupApproved"
                    $disabled++
                }
            }
        } catch { }
    }
    return $disabled
}

function Invoke-ExtremeStartup {
    $total = 0
    foreach ($entry in $script:StartupToggles) {
        if (-not $entry.Toggle.IsChecked) { continue }
        $total += Disable-StartupApp -Pattern $entry.Pattern
    }
    $status = if ($total -gt 0) { "Startup: disabled $total startup entries. Test with a restart — security, audio and driver helpers were never touched." } else { 'Startup: nothing matching the checked apps was found in the Run keys. They may already be disabled, or start another way.' }
    if ($total -gt 0) {
        $bf = Save-WinSlimBackup
        if ($bf) { Update-UndoButton; $status += " Backup saved — Home → Undo Last Changes puts them back." }
    }
    $window.FindName('LblExtremeStatus').Text = $status
    $statusLabel.Text = $status
    Write-Log "extreme debloat: $status"
}

function Invoke-ExtremeServices {
    $total = 0
    foreach ($entry in $script:ExtremeServiceToggles) {
        if (-not $entry.Toggle.IsChecked) { continue }
        Set-ServiceOff $entry.Service
        $total++
    }
    $status = if ($total -gt 0) { "Services: applied $total service changes. Test Wi-Fi, audio, printing and search before doing the next group." } else { 'Services: nothing checked. These are test-first — check one, apply, test, then do the next.' }
    if ($total -gt 0) {
        $bf = Save-WinSlimBackup
        if ($bf) { Update-UndoButton }
    }
    $window.FindName('LblExtremeStatus').Text = $status
    $statusLabel.Text = $status
    Write-Log "extreme debloat: $status"
}

function Invoke-ExtremeStorage {
    $beforeGB = Get-DriveFreeGB
    if ($null -eq $beforeGB) { $beforeGB = 0 }
    try { Clear-RecycleBin -Force -ErrorAction SilentlyContinue; Write-Log 'storage: Recycle Bin emptied' } catch { }
    try {
        Set-RegValue 'HKCU:\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy' '01' 1
        Write-Log 'storage: Storage Sense turned on'
    } catch { }
    $afterGB = Get-DriveFreeGB
    if ($null -eq $afterGB) { $afterGB = 0 }
    $freed = [math]::Round($afterGB - $beforeGB, 2)
    $status = "Storage cleanup done. Free space on C: $beforeGB GB -> $afterGB GB ($freed GB freed by the Recycle Bin). Temp files are in Tweaks > Cleanup."
    $window.FindName('LblExtremeStorage').Text = $status
    $window.FindName('LblExtremeStatus').Text = $status
    $statusLabel.Text = $status
    Write-Log "extreme debloat: $status"
}

function Invoke-ExtremeReview {
    # v10: Get-WindowsOptionalFeature is slow (10s+) — tell the user
    # first so the window does not look frozen.
    $window.FindName('LblExtremeStatus').Text = 'Listing tasks and features — this can take about 10 seconds...'
    $statusLabel.Text = 'Listing tasks and features...'
    Pump-UI
    try {
        $tasks = @(Get-ScheduledTask -ErrorAction Stop | Where-Object { $_.TaskPath -notlike '\Microsoft\Windows\*' -and $_.TaskPath -notlike '\Microsoft\*' })
        Write-Log "review: $($tasks.Count) third-party scheduled tasks found"
        foreach ($t in ($tasks | Select-Object -First 20)) { Write-Log "review task: $($t.TaskPath)$($t.TaskName) [$($t.State)]" }
    } catch { Write-Log "review: could not list scheduled tasks: $($_.Exception.Message)" 'WARN' }
    try {
        $feats = @(Get-WindowsOptionalFeature -Online -ErrorAction Stop | Where-Object { $_.State -eq 'Enabled' })
        Write-Log "review: $($feats.Count) optional Windows features enabled"
        foreach ($f in ($feats | Select-Object -First 20)) { Write-Log "review feature: $($f.FeatureName)" }
    } catch { Write-Log "review: could not list optional features: $($_.Exception.Message)" 'WARN' }
    $status = 'Review listed in the Log tab: third-party scheduled tasks and enabled optional features. Nothing was deleted — review them yourself before removing anything.'
    $window.FindName('LblExtremeReview').Text = $status
    $window.FindName('LblExtremeStatus').Text = $status
    Write-Log 'extreme debloat: review done, nothing deleted'
}

# ---------------- hardware monitor + game profiles (v7) ----------------
$script:HwTimer = $null
$script:GameList = @()
$script:GameToggles = @()
$script:AutoBoostTimer = $null
$script:AutoBoosted = @()

function Get-HardwareSample {
    $cpuTemp = 'N/A'; $gpuTemp = 'N/A'; $vramUsed = 'N/A'; $vramTotal = 'N/A'; $gpuUtil = 'N/A'
    try {
        $tz = Get-CimInstance -Namespace root/wmi -ClassName MSAcpi_ThermalZoneTemperature -ErrorAction Stop |
            Select-Object -First 1
        if ($tz -and $tz.CurrentTemperature) {
            $cpuTemp = "$([math]::Round(($tz.CurrentTemperature - 2732) / 10, 1)) C"
        }
    } catch { }
    try {
        $smi = Get-Command nvidia-smi -ErrorAction Stop
        if ($smi) {
            $out = & nvidia-smi --query-gpu=temperature.gpu,memory.used,memory.total,utilization.gpu --format=csv,noheader,nounits 2>$null
            if ($out) {
                $parts = "$out".Split(',')
                if ($parts.Count -ge 4) {
                    $gpuTemp = "$($parts[0].Trim()) C"
                    $vramUsed = "$($parts[1].Trim()) MB"
                    $vramTotal = "$($parts[2].Trim()) MB"
                    $gpuUtil = "$($parts[3].Trim())%"
                }
            }
        }
    } catch { }
    $ssdText = 'N/A'; $battText = 'N/A'
    try {
        $disk = Get-PhysicalDisk -ErrorAction Stop | Where-Object { $_.MediaType -eq 'SSD' } | Select-Object -First 1
        if ($disk) {
            $rel = Get-StorageReliabilityCounter -PhysicalDisk $disk -ErrorAction SilentlyContinue
            $wear = if ($rel -and $null -ne $rel.Wear) { "$($rel.Wear)%" } else { 'N/A' }
            $temp = if ($rel -and $rel.Temperature) { "$($rel.Temperature) C" } else { 'N/A' }
            $ssdText = "$($disk.FriendlyName) — wear $wear, temp $temp"
        }
    } catch { }
    try {
        $batt = Get-CimInstance -ClassName Win32_Battery -ErrorAction Stop | Select-Object -First 1
        if ($batt -and $batt.DesignCapacity -and $batt.FullChargeCapacity) {
            $wearPct = [math]::Round((1 - ($batt.FullChargeCapacity / $batt.DesignCapacity)) * 100, 1)
            $battText = "Wear $wearPct% (design $($batt.DesignCapacity) mWh, full charge $($batt.FullChargeCapacity) mWh)"
        }
    } catch { }
    $perf = Get-PerfSample
    return @{ CPU = $perf.CPU; RAM = $perf.RAM; FreeRAMGB = $perf.FreeRAMGB; CPUTemp = $cpuTemp; GPUTemp = $gpuTemp; VRAMUsed = $vramUsed; VRAMTotal = $vramTotal; GPUUtil = $gpuUtil; SSD = $ssdText; Battery = $battText }
}

function Update-HardwareLabels {
    # v10.5: same timer protection as Invoke-PerfTick — a bad sample
    # logs its line and retries instead of killing the tool.
    try {
    $h = Get-HardwareSample
    $window.FindName('LblHwCPU').Text = "CPU: $($h.CPU)% | RAM: $($h.RAM)% used, $($h.FreeRAMGB) GB free"
    $window.FindName('LblHwGPU').Text = "GPU: $($h.GPUUtil) utilisation"
    $window.FindName('LblHwTemp').Text = "Temperature: CPU $($h.CPUTemp) | GPU $($h.GPUTemp)"
    $window.FindName('LblHwVRAM').Text = "VRAM: $($h.VRAMUsed) used of $($h.VRAMTotal)"
    $window.FindName('LblHwSSD').Text = "SSD: $($h.SSD)"
    $window.FindName('LblHwBattery').Text = "Battery: $($h.Battery)"
    Write-Log "hardware: CPU $($h.CPU)% GPU $($h.GPUUtil) CPU temp $($h.CPUTemp) GPU temp $($h.GPUTemp) VRAM $($h.VRAMUsed)/$($h.VRAMTotal) SSD $($h.SSD)"
    } catch {
        Write-Log "hardware tick failed (retrying): $($_.Exception.Message) at line $($_.InvocationInfo.ScriptLineNumber)" 'WARN'
    }
}

function Find-InstalledGames {
    $games = @()
    # MSI App Player / BlueStacks — Free Fire Max lives here.
    $msiPaths = @(
        'C:\Program Files\MSI App Player\HD-Player.exe',
        'C:\Program Files\BlueStacks_nxt\HD-Player.exe',
        'C:\Program Files (x86)\BlueStacks\HD-Player.exe'
    )
    foreach ($path in $msiPaths) {
        if (Test-Path $path) { $games += @{ Name = 'Free Fire Max (MSI App Player / BlueStacks)'; Exe = 'HD-Player'; Path = $path }; break }
    }
    if (-not ($games | Where-Object { $_.Exe -eq 'HD-Player' })) {
        if (Get-Process -Name 'HD-Player' -ErrorAction SilentlyContinue) {
            $games += @{ Name = 'Free Fire Max (MSI App Player / BlueStacks — running now)'; Exe = 'HD-Player'; Path = '' }
        }
    }
    # Steam — appmanifest files in steamapps.
    try {
        $steamPath = $null
        foreach ($key in @('HKCU:\Software\Valve\Steam', 'HKLM:\Software\Valve\Steam', 'HKLM:\Software\WOW6432Node\Valve\Steam')) {
            if (Test-Path $key) { $sp = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue; if ($null -ne $sp -and $null -ne $sp.PSObject.Properties['SteamPath']) { $steamPath = $sp.SteamPath }; if ($steamPath) { break } }
        }
        if ($steamPath -and (Test-Path "$steamPath\steamapps")) {
            foreach ($file in (Get-ChildItem "$steamPath\steamapps\appmanifest_*.acf" -ErrorAction SilentlyContinue)) {
                $text = Get-Content $file.FullName -Raw -ErrorAction SilentlyContinue
                $m = [regex]::Match($text, '"name"\s+"([^"]+)"')
                if ($m.Success) { $games += @{ Name = "$($m.Groups[1].Value) (Steam)"; Exe = ''; Path = $file.FullName } }
            }
        }
    } catch { }
    # Epic Games — manifest .item files are JSON.
    try {
        $epicDir = Join-Path $env:ProgramData 'Epic\EpicGamesLauncher\Data\Manifests'
        if (Test-Path $epicDir) {
            foreach ($file in (Get-ChildItem "$epicDir\*.item" -ErrorAction SilentlyContinue)) {
                $j = Get-Content $file.FullName -Raw -ErrorAction SilentlyContinue | ConvertFrom-Json -ErrorAction SilentlyContinue
                # v10: LaunchExecutable is a filename like
                # "FortniteClient-Win64-Shipping.exe" — Get-Process -Name
                # never matches a name with ".exe", so Epic games could
                # never be boosted. Strip path and extension.
                if ($j -and $j.DisplayName) { $games += @{ Name = "$($j.DisplayName) (Epic)"; Exe = [System.IO.Path]::GetFileNameWithoutExtension("$($j.LaunchExecutable)"); Path = $j.InstallLocation } }
            }
        }
    } catch { }
    return $games
}

function Save-GameProfiles {
    try {
        $sel = @($script:GameToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Exe })
        $obj = @{ SelectedExes = $sel; Updated = (Get-Date).ToString('yyyy-MM-dd HH:mm') }
        $obj | ConvertTo-Json | Set-Content -Path (Join-Path $script:LogDir 'game-profiles.json') -Force
    } catch { }
}

function Invoke-GameBoostFor {
    param([string]$ExeName)
    if (-not $ExeName) { Write-Log 'game profile: no exe for this game, use the Boost list instead' 'WARN'; return }
    $procs = @(Get-Process -Name $ExeName -ErrorAction SilentlyContinue)
    if ($procs.Count -eq 0) { Write-Log "game profile: $ExeName is not running yet — start the game, then Boost again"; $window.FindName('LblBoostStatus').Text = "$ExeName is not running yet. Start the game, then click Boost Selected Game again."; return }
    $affinity = Get-BoostAffinity
    $boosted = 0
    foreach ($proc in $procs) {
        try {
            if (-not ($script:BoostedProcs | Where-Object { $_.Id -eq $proc.Id })) {
                $origAff = $null
                try { $origAff = $proc.ProcessorAffinity } catch { }
                $script:BoostedProcs += @{ Id = $proc.Id; Name = $proc.ProcessName; Priority = $proc.PriorityClass; Affinity = $origAff }
            }
            $proc.PriorityClass = 'High'
            if ($null -ne $affinity) { $proc.ProcessorAffinity = $affinity }
            $boosted++
        } catch { }
    }
    $status = "Boosted $ExeName to High priority ($boosted process(es)). Use Restore to put it back."
    $window.FindName('LblBoostStatus').Text = $status
    $statusLabel.Text = $status
    Write-Log "game profile: $status"
    Save-GameProfiles
}

function Start-AutoBoost {
    if ($null -eq $script:AutoBoostTimer) {
        $script:AutoBoostTimer = New-Object System.Windows.Threading.DispatcherTimer
        $script:AutoBoostTimer.Interval = [System.TimeSpan]::FromSeconds(2)
        $script:AutoBoostTimer.Add_Tick({
            # v10.5: timer protection — a bad tick logs its line and
            # retries instead of killing the tool (see Invoke-PerfTick).
            try {
            $boostNames = @($script:BoostToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Process })
            foreach ($name in $boostNames) {
                foreach ($proc in (Get-Process -Name $name -ErrorAction SilentlyContinue)) {
                    if ($script:AutoBoosted -contains $proc.Id) { continue }
                    try {
                        if (-not ($script:BoostedProcs | Where-Object { $_.Id -eq $proc.Id })) {
                            $origAff = $null
                            try { $origAff = $proc.ProcessorAffinity } catch { }
                            $script:BoostedProcs += @{ Id = $proc.Id; Name = $proc.ProcessName; Priority = $proc.PriorityClass; Affinity = $origAff }
                        }
                        $proc.PriorityClass = 'High'
                        # v10: affinity is cached per session now — v9 ran
                        # a CIM query for every game process on every tick.
                        $aff = Get-BoostAffinity
                        if ($null -ne $aff) { $proc.ProcessorAffinity = $aff }
                        $script:AutoBoosted += $proc.Id
                        Write-Log "auto boost: $name ($($proc.Id)) started, set to High"
                        $window.FindName('LblBoostAuto').Text = "Auto Boost is on. Boosted $name just now — Restore puts it back."
                    } catch { }
                }
            }
            } catch {
                Write-Log "auto boost tick failed (retrying): $($_.Exception.Message) at line $($_.InvocationInfo.ScriptLineNumber)" 'WARN'
            }
        })
    }
    $script:AutoBoosted = @()
    $script:AutoBoostTimer.Start()
    $window.FindName('BtnBoostAuto').Content = 'Stop Auto Boost'
    $window.FindName('LblBoostAuto').Text = 'Auto Boost is on. It checks every 2 seconds and boosts a Boost-list game as soon as it starts — only while WinSlim is open.'
    Write-Log 'auto boost: started (2s, only while WinSlim is open)'
}

function Stop-AutoBoost {
    if ($null -ne $script:AutoBoostTimer -and $script:AutoBoostTimer.IsEnabled) { $script:AutoBoostTimer.Stop() }
    $window.FindName('BtnBoostAuto').Content = 'Start Auto Boost'
    $window.FindName('LblBoostAuto').Text = 'Auto Boost is off. When on, it checks every 2 seconds and boosts a Boost-list game as soon as it starts — only while WinSlim is open, no resident service.'
    Write-Log 'auto boost: stopped'
}

# ---------------- health check (v8) ----------------
# Read-only: this page changes nothing, it only reports green/red.
function Get-HealthChecks {
    $checks = @()
    # GPU driver
    try {
        $gpu = Get-CimInstance -ClassName Win32_VideoController -ErrorAction Stop |
            Where-Object { $_.Name -notlike '*Basic Display*' } | Select-Object -First 1
        if ($gpu) { $checks += @{ Name = 'GPU driver'; Status = 'OK'; Detail = "$($gpu.Name) — driver $($gpu.DriverVersion)" } }
        else { $checks += @{ Name = 'GPU driver'; Status = 'FAIL'; Detail = 'No GPU found in Win32_VideoController' } }
    } catch { $checks += @{ Name = 'GPU driver'; Status = 'FAIL'; Detail = "Could not read GPU: $($_.Exception.Message)" } }
    # Windows Update — last hotfix + service state.
    try {
        $hotfix = Get-HotFix -ErrorAction Stop | Sort-Object InstalledOn -Descending | Select-Object -First 1
        $svc = Get-Service -Name 'wuauserv' -ErrorAction SilentlyContinue
        $detail = if ($hotfix) { "Last update $($hotfix.HotFixID) on $($hotfix.InstalledOn.ToString('yyyy-MM-dd'))" } else { 'No hotfix found' }
        if ($svc) { $detail += ", Windows Update service: $($svc.Status)" }
        $checks += @{ Name = 'Windows Update'; Status = 'OK'; Detail = $detail }
    } catch { $checks += @{ Name = 'Windows Update'; Status = 'WARN'; Detail = "Could not read update history: $($_.Exception.Message)" } }
    # SSD free space + TRIM
    try {
        $drive = Get-PSDrive -Name 'C' -ErrorAction Stop
        $freePct = [math]::Round($drive.Free / ($drive.Free + $drive.Used) * 100, 1)
        $status = if ($freePct -ge 15) { 'OK' } elseif ($freePct -ge 10) { 'WARN' } else { 'FAIL' }
        $checks += @{ Name = 'SSD free space'; Status = $status; Detail = "C: $freePct% free ($([math]::Round($drive.Free / 1GB, 1)) GB free) — keep at least 15% free or the SSD slows down" }
    } catch { $checks += @{ Name = 'SSD free space'; Status = 'WARN'; Detail = "Could not read C: $($_.Exception.Message)" } }
    try {
        $trim = & fsutil behavior query DisableDeleteNotify 2>$null
        $trimOn = "$trim" -match '= 0'
        $checks += @{ Name = 'SSD TRIM'; Status = $(if ($trimOn) { 'OK' } else { 'FAIL' }); Detail = $(if ($trimOn) { 'TRIM is on (DisableDeleteNotify = 0)' } else { "TRIM looks off: $trim" }) }
    } catch { $checks += @{ Name = 'SSD TRIM'; Status = 'WARN'; Detail = 'Could not run fsutil' } }
    # Game Mode
    try {
        # v10: the real value is 'AutoGameModeEnabled' — 'AutoGameMode'
        # is ignored by Windows, so Health Check always reported Game
        # Mode off even after the tweak turned it on.
        $gm = Get-ItemProperty -Path 'HKCU:\Software\Microsoft\GameBar' -Name 'AutoGameModeEnabled' -ErrorAction SilentlyContinue
        $on = $gm -and $gm.AutoGameModeEnabled -eq 1
        $checks += @{ Name = 'Game Mode'; Status = $(if ($on) { 'OK' } else { 'WARN' }); Detail = $(if ($on) { 'Game Mode is on' } else { 'Game Mode is off — turn it on in Tweaks > Gaming' }) }
    } catch { $checks += @{ Name = 'Game Mode'; Status = 'WARN'; Detail = 'Could not read Game Mode setting' } }
    # HAGS — hardware GPU scheduling, HwSchMode = 2
    try {
        $hags = Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'HwSchMode' -ErrorAction SilentlyContinue
        $on = $hags -and $hags.HwSchMode -eq 2
        $checks += @{ Name = 'Hardware GPU scheduling'; Status = $(if ($on) { 'OK' } else { 'WARN' }); Detail = $(if ($on) { 'HAGS is on (HwSchMode = 2)' } else { 'HAGS is off — turn it on in Tweaks > Gaming' }) }
    } catch { $checks += @{ Name = 'Hardware GPU scheduling'; Status = 'WARN'; Detail = 'Could not read HAGS setting' } }
    # Power plan
    try {
        $plan = & powercfg /getactivescheme 2>$null
        $good = "$plan" -match 'Ultimate Performance|High performance'
        $checks += @{ Name = 'Power plan'; Status = $(if ($good) { 'OK' } else { 'WARN' }); Detail = "$plan".Trim() }
    } catch { $checks += @{ Name = 'Power plan'; Status = 'WARN'; Detail = 'Could not read power plan' } }
    # Page file
    try {
        $cs = Get-CimInstance -ClassName Win32_ComputerSystem -ErrorAction Stop
        $on = $cs.AutomaticManagedPagefile
        $checks += @{ Name = 'Page file'; Status = $(if ($on) { 'OK' } else { 'WARN' }); Detail = $(if ($on) { 'Page file is system-managed (leave it that way)' } else { 'Page file is custom — system-managed is recommended' }) }
    } catch { $checks += @{ Name = 'Page file'; Status = 'WARN'; Detail = 'Could not read page file setting' } }
    # RAM free
    try {
        $perf = Get-PerfSample
        $status = if ($perf.FreeRAMGB -ge 4) { 'OK' } elseif ($perf.FreeRAMGB -ge 2) { 'WARN' } else { 'FAIL' }
        $checks += @{ Name = 'Free RAM'; Status = $status; Detail = "$($perf.FreeRAMGB) GB free, $($perf.RAM)% used — close Chrome / Java before gaming if this is low" }
    } catch { $checks += @{ Name = 'Free RAM'; Status = 'WARN'; Detail = 'Could not sample RAM' } }
    # Disk health
    try {
        $disk = Get-PhysicalDisk -ErrorAction Stop | Select-Object -First 1
        $ok = $disk -and $disk.HealthStatus -eq 'Healthy'
        $checks += @{ Name = 'Disk health'; Status = $(if ($ok) { 'OK' } else { 'WARN' }); Detail = if ($disk) { "$($disk.FriendlyName) — $($disk.HealthStatus), $($disk.OperationalStatus)" } else { 'No physical disk found' } }
    } catch { $checks += @{ Name = 'Disk health'; Status = 'WARN'; Detail = "Could not read disk health: $($_.Exception.Message)" } }
    return $checks
}

function Invoke-HealthCheck {
    $list = $window.FindName('ListHealth')
    $list.Children.Clear()
    $checks = Get-HealthChecks
    $okCount = 0
    foreach ($c in $checks) {
        if ($c.Status -eq 'OK') { $okCount++ }
        $tb = New-Object System.Windows.Controls.TextBlock
        $tb.Text = "$($c.Status) — $($c.Name): $($c.Detail)"
        $tb.Foreground = Convert-Brush $(if ($c.Status -eq 'OK') { '#22C55E' } elseif ($c.Status -eq 'WARN') { '#F59E0B' } else { '#EF4444' })
        $tb.FontSize = 13
        $tb.TextWrapping = 'Wrap'
        $tb.Margin = New-Object System.Windows.Thickness(0, 0, 0, 8)
        [void]$list.Children.Add($tb)
        Write-Log "health: $($c.Status) — $($c.Name): $($c.Detail)"
    }
    $summary = "$okCount / $($checks.Count) checks green."
    $window.FindName('LblHealthSummary').Text = $summary
    $statusLabel.Text = "Health Check done. $summary"
    Write-Log "health check done: $summary"
}

# ---------------- real-time boost (v10) ----------------
# The headline v10 feature. A DispatcherTimer watches the checked Boost
# games every 2 seconds while they run: if anything (the game, Windows,
# another tool) drops a game below High priority, WinSlim puts it back.
# On a timer (default 5 min) it also clears standby memory and trims
# background working sets. Browsers chosen in the Suspend list are
# suspended while the game runs and resumed when it ends. When the game
# exits, or you press Stop, every priority, affinity and suspended
# process is restored. Nothing is killed, Discord is never touched, and
# there is no resident service — the timer only lives while WinSlim is
# open. Preview shows the plan without starting anything.
$script:RTBoost = @{
    Timer = $null; Active = $false; TickCount = 0; NoGameTicks = 0
    IntervalMin = 5; Originals = @{}; SuspendedIds = @(); StartedAt = $null
}

function Get-RTBoostGameNames {
    # v10.6: same unrolling bug as Find-InstalledGames — a bare
    # `return @()` becomes $null, and the callers (Start Real-Time
    # Boost, Preview) read .Count, so starting with no game checked
    # would crash. The leading comma returns the array itself, so
    # callers always get an array (possibly empty).
    $names = @($script:BoostToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Process })
    return , $names
}

function Get-RTBoostIntervalMin {
    $mins = @(1, 5, 10)
    $cb = $window.FindName('CmbRTInterval')
    if ($null -eq $cb -or $cb.SelectedIndex -lt 0 -or $cb.SelectedIndex -ge $mins.Count) { return 5 }
    return $mins[$cb.SelectedIndex]
}

function Update-RTBoostUI {
    param([string]$Text)
    $lbl = $window.FindName('LblRTBoost')
    if ($null -ne $lbl) { $lbl.Text = $Text }
    $btn = $window.FindName('BtnRTBoost')
    if ($null -ne $btn) { $btn.Content = if ($script:RTBoost.Active) { 'Stop Real-Time Boost' } else { 'Start Real-Time Boost' } }
    $home = $window.FindName('LblHomeRT')
    if ($null -ne $home) {
        $home.Text = if ($script:RTBoost.Active) { "Real-Time Boost: ON — $Text" } else { 'Real-Time Boost: off — open Game Boost to start it.' }
    }
}

function Invoke-RTBoostTrim {
    $before = Get-PerfSample
    $standby = Clear-StandbyMemory
    $names = Get-RTBoostGameNames
    $trimmed = Trim-WorkingSets -SkipProcs ($names + @('Discord'))
    $after = Get-PerfSample
    $freeDelta = [math]::Round($after.FreeRAMGB - $before.FreeRAMGB, 2)
    Write-Log "real-time boost: timer trim — standby cleared = $standby, trimmed $trimmed processes, free RAM $($before.FreeRAMGB) GB -> $($after.FreeRAMGB) GB ($freeDelta GB)"
}

function Start-RealTimeBoost {
    if ($script:RTBoost.Active) { return }
    Build-GameBoostLists
    $names = Get-RTBoostGameNames
    if ($names.Count -eq 0) {
        Update-RTBoostUI 'No game selected. Check a game in the Boost list above first.'
        Write-Log 'real-time boost: not started — no game selected in the Boost list'
        return
    }
    $running = @()
    foreach ($n in $names) { $running += @(Get-Process -Name $n -ErrorAction SilentlyContinue) }
    if ($running.Count -eq 0) {
        Update-RTBoostUI "None of the selected games ($($names -join ', ')) is running yet. Start the game first, then Start Real-Time Boost."
        Write-Log 'real-time boost: not started — selected game is not running yet'
        return
    }
    # Auto Boost and Real-Time Boost both manage priorities — run one.
    if ($null -ne $script:AutoBoostTimer -and $script:AutoBoostTimer.IsEnabled) {
        Stop-AutoBoost
        Write-Log 'real-time boost: Auto Boost stopped (only one live booster runs at a time)'
    }
    $script:RTBoost.IntervalMin = Get-RTBoostIntervalMin
    $script:RTBoost.Originals = @{}
    $script:RTBoost.SuspendedIds = @()
    $script:RTBoost.TickCount = 0
    $script:RTBoost.NoGameTicks = 0
    $script:RTBoost.StartedAt = Get-Date
    # Suspend the checked browsers now — resumed on stop / game exit.
    $suspendNames = @($script:SuspendToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Process })
    foreach ($name in $suspendNames) {
        if ($names -contains $name) { continue }
        if ($script:NeverTouchProcs -contains $name) { continue }
        foreach ($proc in (Get-Process -Name $name -ErrorAction SilentlyContinue)) {
            try {
                if ($script:NativeAvailable -and [WinSlimNative]::NtSuspendProcess($proc.Handle) -eq 0) {
                    $script:RTBoost.SuspendedIds += $proc.Id
                }
            } catch { }
        }
    }
    if ($null -eq $script:RTBoost.Timer) {
        $script:RTBoost.Timer = New-Object System.Windows.Threading.DispatcherTimer
        $script:RTBoost.Timer.Interval = [System.TimeSpan]::FromSeconds(2)
        $script:RTBoost.Timer.Add_Tick({ Invoke-RTBoostTick })
    }
    $script:RTBoost.Active = $true
    $script:RTBoost.Timer.Start()
    $mins = $script:RTBoost.IntervalMin
    Update-RTBoostUI "Real-Time Boost is ON for $($names -join ', '). Watching every 2s, clearing standby memory every $mins min. Suspended $($script:RTBoost.SuspendedIds.Count) background process(es)."
    Write-Log "real-time boost: started for $($names -join ', ') — trim every $mins min, suspended $($script:RTBoost.SuspendedIds.Count) background process(es)"
}

function Invoke-RTBoostTick {
    # v10.5: timer protection — a bad tick logs its line and retries
    # instead of killing the tool (see Invoke-PerfTick).
    try {
    if (-not $script:RTBoost.Active) { return }
    $names = Get-RTBoostGameNames
    $running = @()
    foreach ($n in $names) { $running += @(Get-Process -Name $n -ErrorAction SilentlyContinue) }
    if ($running.Count -eq 0) {
        $script:RTBoost.NoGameTicks++
        if ($script:RTBoost.NoGameTicks -ge 3) {
            Stop-RealTimeBoost -Reason 'game closed'
        }
        return
    }
    $script:RTBoost.NoGameTicks = 0
    $affinity = Get-BoostAffinity
    foreach ($proc in $running) {
        try {
            if (-not $script:RTBoost.Originals.ContainsKey($proc.Id)) {
                $origAff = $null
                try { $origAff = $proc.ProcessorAffinity } catch { }
                $script:RTBoost.Originals[$proc.Id] = @{ Name = $proc.ProcessName; Priority = $proc.PriorityClass; Affinity = $origAff }
            }
            if ($proc.PriorityClass -ne 'High') {
                $proc.PriorityClass = 'High'
                Write-Log "real-time boost: $($proc.ProcessName) ($($proc.Id)) dropped below High — put back to High"
            }
            if ($null -ne $affinity -and $proc.ProcessorAffinity -ne $affinity) {
                $proc.ProcessorAffinity = $affinity
            }
        } catch { }
    }
    $script:RTBoost.TickCount++
    $ticksPerTrim = $script:RTBoost.IntervalMin * 30
    if ($ticksPerTrim -gt 0 -and ($script:RTBoost.TickCount % $ticksPerTrim) -eq 0) {
        Invoke-RTBoostTrim
    }
    $mins = [math]::Floor(((Get-Date) - $script:RTBoost.StartedAt).TotalMinutes)
    $remainMin = (($ticksPerTrim - ($script:RTBoost.TickCount % $ticksPerTrim)) * 2 / 60).ToString('0.0')
    Update-RTBoostUI "Real-Time Boost is ON ($mins min) — watching $($names -join ', '), $($running.Count) game process(es) at High. Next standby clear in $remainMin min."
    } catch {
        Write-Log "real-time boost tick failed (retrying): $($_.Exception.Message) at line $($_.InvocationInfo.ScriptLineNumber)" 'WARN'
    }
}

function Stop-RealTimeBoost {
    param([string]$Reason = 'stopped')
    if (-not $script:RTBoost.Active -and $null -eq $script:RTBoost.Timer) { return }
    if ($null -ne $script:RTBoost.Timer -and $script:RTBoost.Timer.IsEnabled) { $script:RTBoost.Timer.Stop() }
    $script:RTBoost.Active = $false
    # Restore every game process to the priority + affinity it had before.
    $restored = 0
    foreach ($id in @($script:RTBoost.Originals.Keys)) {
        try {
            $proc = Get-Process -Id $id -ErrorAction Stop
            $orig = $script:RTBoost.Originals[$id]
            $proc.PriorityClass = $orig.Priority
            if ($null -ne $orig.Affinity) {
                try { $proc.ProcessorAffinity = $orig.Affinity } catch { }
            }
            $restored++
        } catch { }
    }
    $script:RTBoost.Originals = @{}
    # Resume the browsers that were suspended at start.
    $resumed = 0
    foreach ($id in $script:RTBoost.SuspendedIds) {
        try {
            $proc = Get-Process -Id $id -ErrorAction Stop
            if ($script:NativeAvailable -and [WinSlimNative]::NtResumeProcess($proc.Handle) -eq 0) { $resumed++ }
        } catch { }
    }
    $script:RTBoost.SuspendedIds = @()
    Update-RTBoostUI "Real-Time Boost is off ($Reason). Restored $restored game process(es) and resumed $resumed suspended app(s)."
    Write-Log "real-time boost: stopped ($Reason) — restored $restored game process(es), resumed $resumed suspended app(s)"
}

function Show-RTBoostPreview {
    Build-GameBoostLists
    $names = Get-RTBoostGameNames
    $suspendNames = @($script:SuspendToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Process })
    $mins = Get-RTBoostIntervalMin
    if ($names.Count -eq 0) {
        Write-Log '[PREVIEW] Real-Time Boost would do nothing — no game is checked in the Boost list.'
        Update-RTBoostUI 'Preview: no game selected — check a game in the Boost list first.'
        return
    }
    $running = @()
    foreach ($n in $names) { $running += @(Get-Process -Name $n -ErrorAction SilentlyContinue) }
    $state = if ($running.Count -gt 0) { "$($running.Count) game process(es) running now" } else { 'game is not running yet — Start will wait for you to launch it' }
    Write-Log "[PREVIEW] Real-Time Boost would: keep $($names -join ', ') at High priority (re-applied every 2s if dropped), clear standby memory + trim background apps every $mins min, suspend $($suspendNames.Count) background app(s) ($($suspendNames -join ', ')), and restore everything when the game closes. $state. Nothing was changed."
    Update-RTBoostUI "Preview logged — see the Log tab. Would watch $($names -join ', '), trim every $mins min, suspend $($suspendNames.Count) app(s). Nothing was changed."
}

# ---------------- dashboard + one-click optimise (v9) ----------------
function Get-DriveFreeGB {
    # v10: the safe way to read free space. (Get-PSDrive).Free throws
    # under StrictMode when the drive object is $null — v9 did this
    # unguarded in One-Click and Extreme Storage, where one failed
    # read aborted the whole run.
    param([string]$Drive = 'C')
    $d = Get-PSDrive -Name $Drive -ErrorAction SilentlyContinue
    if ($null -eq $d -or $null -eq $d.Free) { return $null }
    return [math]::Round($d.Free / 1GB, 2)
}

function Update-Dashboard {
    try {
        $s = Get-PerfSample
        $window.FindName('LblDashRAM').Text = "$($s.FreeRAMGB) GB"
        $window.FindName('LblDashCPU').Text = "$($s.CPU)%"
        $window.FindName('LblDashProc').Text = "$($s.Processes)"
        $drive = Get-PSDrive -Name 'C' -ErrorAction SilentlyContinue
        if ($drive) { $window.FindName('LblDashDisk').Text = "$([math]::Round($drive.Free / 1GB, 1)) GB" }
    } catch { }
}

function Set-OneClickProgress {
    param([int]$Value, [string]$Step)
    $window.FindName('PbOneClick').Value = $Value
    $window.FindName('LblDashStep').Text = $Step
    $window.UpdateLayout()
}

function Invoke-OneClickOptimise {
    $btn = $window.FindName('BtnOneClick')
    $btn.IsEnabled = $false
    try {
        $start = Get-Date
        $before = Get-PerfSample
        $beforeFree = Get-DriveFreeGB
        if ($null -eq $beforeFree) { $beforeFree = 0 }
        Set-OneClickProgress -Value 5 -Step 'Starting — snapshot taken.'
        # 1. Power plan: Ultimate, fallback High Performance. Back up the current plan first.
        Set-OneClickProgress -Value 15 -Step '1 of 6: Power plan → Ultimate Performance.'
        try {
            $schemeOut = & powercfg /getactivescheme 2>$null
            if ($schemeOut -match '([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})') {
                Add-MiscBackup @{ Kind = 'PowerPlan'; Scheme = $Matches[1] }
            }
            & powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null
            if ($LASTEXITCODE -ne 0) {
                & powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null
                Write-Log 'one-click: Ultimate plan not available, used High Performance'
            } else { Write-Log 'one-click: power plan set to Ultimate Performance' }
        } catch { Write-Log "one-click: could not set power plan: $($_.Exception.Message)" 'WARN' }
        # 2. Game Mode + HAGS on (Set-RegValue backs them up for Undo).
        # v10: wrapped in its own try/catch — the HKLM write fails
        # without admin, and in v9 that aborted the whole One-Click run.
        # Also 'AutoGameModeEnabled' is the real value: 'AutoGameMode'
        # (v9) is ignored by Windows, so One-Click never actually
        # turned Game Mode on.
        Set-OneClickProgress -Value 30 -Step '2 of 6: Game Mode + hardware GPU scheduling on.'
        try {
            Set-RegValue 'HKCU:\Software\Microsoft\GameBar' 'AutoGameModeEnabled' 1
            Set-RegValue 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' 'HwSchMode' 2
            Write-Log 'one-click: Game Mode and HAGS turned on'
        } catch { Write-Log "one-click: could not turn on Game Mode / HAGS: $($_.Exception.Message)" 'WARN' }
        # 3. RAM: clear standby + trim working sets (never Discord / system / the game).
        Set-OneClickProgress -Value 50 -Step '3 of 6: Freeing RAM — clearing standby memory and trimming background apps.'
        $standby = Clear-StandbyMemory
        # v10: never trim the game itself or Discord mid-game — v9
        # passed an empty skip list, so One-Click trimmed HD-Player's
        # working set and could cause a hitch while playing.
        $trimmed = Trim-WorkingSets -SkipProcs @('HD-Player', 'Discord')
        Write-Log "one-click: standby cleared = $standby, working sets trimmed for $trimmed processes"
        # 4. Clean temp + flush DNS + empty Recycle Bin.
        Set-OneClickProgress -Value 70 -Step '4 of 6: Cleaning temp files, flushing DNS, emptying Recycle Bin.'
        $removed = 0
        foreach ($dir in @($env:TEMP, 'C:\Windows\Temp')) {
            if ($dir -and (Test-Path $dir)) {
                foreach ($it in (Get-ChildItem -Path $dir -Force -ErrorAction SilentlyContinue)) {
                    if ($it.FullName -eq $script:LogDir) { continue }
                    try { Remove-Item -Path $it.FullName -Recurse -Force -ErrorAction Stop; $removed++ } catch { }
                }
            }
        }
        & ipconfig /flushdns 2>$null | Out-Null
        try { Clear-RecycleBin -Force -ErrorAction Stop } catch { }
        Write-Log "one-click: cleaned $removed temp item(s), flushed DNS, emptied Recycle Bin"
        # 5. Boost HD-Player if it is running (recorded, so Game Boost Restore puts it back).
        Set-OneClickProgress -Value 85 -Step '5 of 6: Boosting the game if it is running.'
        $boosted = 0
        $affinity = Get-BoostAffinity
        foreach ($proc in (Get-Process -Name 'HD-Player' -ErrorAction SilentlyContinue)) {
            try {
                if (-not ($script:BoostedProcs | Where-Object { $_.Id -eq $proc.Id })) {
                    $origAff = $null
                    try { $origAff = $proc.ProcessorAffinity } catch { }
                    $script:BoostedProcs += @{ Id = $proc.Id; Name = $proc.ProcessName; Priority = $proc.PriorityClass; Affinity = $origAff }
                }
                $proc.PriorityClass = 'High'
                if ($null -ne $affinity) { $proc.ProcessorAffinity = $affinity }
                $boosted++
            } catch { }
        }
        Write-Log "one-click: boosted $boosted HD-Player process(es) to High"
        # 6. Before → After, and save the backup so Undo works.
        Set-OneClickProgress -Value 95 -Step '6 of 6: Measuring the difference.'
        $after = Get-PerfSample
        $afterFree = Get-DriveFreeGB
        if ($null -eq $afterFree) { $afterFree = 0 }
        $elapsed = [math]::Round(((Get-Date) - $start).TotalSeconds, 1)
        $freeDelta = [math]::Round($after.FreeRAMGB - $before.FreeRAMGB, 2)
        $bf = Save-WinSlimBackup
        if ($bf) { Update-UndoButton }
        $result = "Done in ${elapsed}s. Free RAM $($before.FreeRAMGB) GB → $($after.FreeRAMGB) GB ($freeDelta GB), CPU $($before.CPU)% → $($after.CPU)%, processes $($before.Processes) → $($after.Processes), C: free $beforeFree GB → $afterFree GB. Trimmed $trimmed apps, cleaned $removed temp items, boosted $boosted game process(es)."
        $window.FindName('LblOneClick').Text = $result
        $statusLabel.Text = $result
        Write-Log "one-click: $result"
        Update-Dashboard
        Set-OneClickProgress -Value 100 -Step 'Done. Open Free Fire and check FPS — the RAM freed above is real, FPS depends on the game.'
    } catch {
        $window.FindName('LblDashStep').Text = "One-Click stopped: $($_.Exception.Message)"
        Write-Log "one-click failed: $($_.Exception.Message)" 'WARN'
    } finally {
        $btn.IsEnabled = $true
    }
}

# ---------------- performance (v3.2) ----------------
# Light by design: no chart library, no background service. Samples use
# CIM PerfFormatted counters (instant snapshots, no 1s Get-Counter block).
# The live timer only runs while the Performance page is open.
$script:PerfSamples = @{
    CPU  = [System.Collections.ArrayList]::new()
    RAM  = [System.Collections.ArrayList]::new()
    GPU  = [System.Collections.ArrayList]::new()
    Disk = [System.Collections.ArrayList]::new()
}
$script:PerfBefore = $null
$script:PerfAfter = $null
$script:PerfTimer = $null


# Navigation
$panels = @{
    Home    = $window.FindName('PanelHome')
    Debloat = $window.FindName('PanelDebloat')
    Tweaks  = $window.FindName('PanelTweaks')
    Privacy = $window.FindName('PanelPrivacy')
    Install = $window.FindName('PanelInstall')
    Discord = $window.FindName('PanelDiscord')
    Updates = $window.FindName('PanelUpdates')
    Performance = $window.FindName('PanelPerformance')
    GameBoost = $window.FindName('PanelGameBoost')
    Extreme = $window.FindName('PanelExtreme')
    Hardware = $window.FindName('PanelHardware')
    Health = $window.FindName('PanelHealth')
    Log     = $window.FindName('PanelLog')
}
$navButtons = @{
    Home    = $window.FindName('NavHome')
    Debloat = $window.FindName('NavDebloat')
    Tweaks  = $window.FindName('NavTweaks')
    Privacy = $window.FindName('NavPrivacy')
    Install = $window.FindName('NavInstall')
    Discord = $window.FindName('NavDiscord')
    Updates = $window.FindName('NavUpdates')
    Performance = $window.FindName('NavPerformance')
    GameBoost = $window.FindName('NavGameBoost')
    Extreme = $window.FindName('NavExtreme')
    Hardware = $window.FindName('NavHardware')
    Health = $window.FindName('NavHealth')
    Log     = $window.FindName('NavLog')
}

function Show-Panel {
    param([string]$Name)
    if ($Name -ne 'Hardware' -and $null -ne $script:HwTimer -and $script:HwTimer.IsEnabled) {
        $script:HwTimer.Stop()
        $btnHw = $window.FindName('BtnHwLive')
        if ($null -ne $btnHw) { $btnHw.Content = 'Start Live' }
    }
    if ($Name -ne 'Performance' -and $null -ne $script:PerfTimer -and $script:PerfTimer.IsEnabled) {
        $script:PerfTimer.Stop()
        $btn = $window.FindName('BtnPerfLive')
        if ($null -ne $btn) { $btn.Content = 'Start Live' }
    }
    # v10: build this page's toggle list on first visit (lazy-load).
    switch ($Name) {
        'Debloat' { Build-DebloatList }
        'Tweaks' { Build-TweaksList }
        'Privacy' { Build-PrivacyList }
        'Install' { Build-InstallList }
        'Discord' { Build-DiscordList }
        'GameBoost' { Build-GameBoostLists }
        'Extreme' { Build-ExtremeLists }
    }
    foreach ($key in $panels.Keys) {
        $panels[$key].Visibility = if ($key -eq $Name) { 'Visible' } else { 'Collapsed' }
        $navButtons[$key].Background = if ($key -eq $Name) { Convert-Brush '#2A2A3D' } else { Convert-Brush 'Transparent' }
        $navButtons[$key].Foreground = if ($key -eq $Name) { Convert-Brush '#FFFFFF' } else { Convert-Brush '#C9C9DA' }
    }
    if ($Name -eq 'Discord') { Update-DiscordStats }
    if ($Name -eq 'Updates') { Update-UpdatesStatus }
    if ($Name -eq 'Home') { Update-Dashboard }
}

$statusLabel = $window.FindName('LblStatus')
$adminLabel = $window.FindName('LblAdmin')
$window.FindName('LblOs').Text = $osName
if (-not $script:IsAdmin) {
    $adminLabel.Text = 'NOT running as Administrator — close this and right-click > Run as Administrator.'
    $adminLabel.Foreground = Convert-Brush '#EF4444'
    $window.FindName('BtnDebloatRun').IsEnabled = $false
    $window.FindName('BtnTweaksRun').IsEnabled = $false
    $window.FindName('BtnPrivacyRun').IsEnabled = $false
    $window.FindName('BtnInstallRun').IsEnabled = $false
    $window.FindName('BtnRestore').IsEnabled = $false
    $window.FindName('BtnHomeRestore').IsEnabled = $false
    $window.FindName('BtnUpdatesRecommended').IsEnabled = $false
    $window.FindName('BtnUpdatesDefault').IsEnabled = $false
    $window.FindName('BtnUpdatesDisable').IsEnabled = $false
    $window.FindName('BtnUpdatesPreview').IsEnabled = $false
}

function Invoke-RestorePoint {
    $statusLabel.Text = 'Creating restore point...'
    Pump-UI
    if (New-WinSlimRestorePoint) { $statusLabel.Text = 'Restore point created.' }
    else { $statusLabel.Text = 'Restore point failed — see Log. System Restore may be off.' }
}

function Set-TogglesChecked {
    param($Toggles, [bool]$Value)
    foreach ($tg in $Toggles) { $tg.IsChecked = $Value }
    Update-HomeCounts
}

function Update-UndoButton {
    $latest = Get-LatestBackupFile
    $btn = $window.FindName('BtnHomeUndo')
    $lbl = $window.FindName('LblUndo')
    if ($latest) {
        $btn.IsEnabled = $true
        $lbl.Text = "Last backup: $([System.IO.Path]::GetFileName($latest))"
    } else {
        $btn.IsEnabled = $false
        $lbl.Text = 'No backup yet — Undo appears after your first run.'
    }
}

function Update-DiscordStats {
    # Discord fixes are per-user files + HKCU, so they do not need admin.
    $lbl = $window.FindName('LblDiscordRam')
    $base = Get-DiscordAppDataPath
    if (-not (Test-Path $base)) {
        $lbl.Text = 'Discord is not installed on this PC (no %AppData%\Discord folder).'
        $window.FindName('BtnDiscordRun').IsEnabled = $false
        $window.FindName('BtnDiscordRestart').IsEnabled = $false
        return
    }
    $mb = Get-DiscordRamMB
    if ($mb -gt 0) { $lbl.Text = "Discord is using $mb MB of RAM right now." }
    else { $lbl.Text = 'Discord is not running right now.' }
    $window.FindName('BtnDiscordRun').IsEnabled = $true
    $window.FindName('BtnDiscordRestart').IsEnabled = $true
}

# ---------------- wiring ----------------
$window.FindName('NavHome').Add_Click({ Show-Panel 'Home' })
$window.FindName('NavDebloat').Add_Click({ Show-Panel 'Debloat' })
$window.FindName('NavTweaks').Add_Click({ Show-Panel 'Tweaks' })
$window.FindName('NavPrivacy').Add_Click({ Show-Panel 'Privacy' })
$window.FindName('NavInstall').Add_Click({ Show-Panel 'Install' })
$window.FindName('NavDiscord').Add_Click({ Show-Panel 'Discord' })
$window.FindName('NavLog').Add_Click({ Show-Panel 'Log' })
$window.FindName('BtnOneClick').Add_Click({ Invoke-OneClickOptimise })
$window.FindName('BtnDashRefresh').Add_Click({ Update-Dashboard })
Update-Dashboard
$window.FindName('NavHealth').Add_Click({ Show-Panel 'Health' })
$window.FindName('BtnHealthCheck').Add_Click({ Invoke-HealthCheck })
$window.FindName('NavHardware').Add_Click({ Show-Panel 'Hardware' })
$window.FindName('BtnHwRefresh').Add_Click({ Update-HardwareLabels })
$window.FindName('BtnHwLive').Add_Click({
    if ($null -eq $script:HwTimer) {
        $script:HwTimer = New-Object System.Windows.Threading.DispatcherTimer
        $script:HwTimer.Interval = [System.TimeSpan]::FromSeconds(2)
        $script:HwTimer.Add_Tick({ Update-HardwareLabels })
    }
    if ($script:HwTimer.IsEnabled) {
        $script:HwTimer.Stop()
        $window.FindName('BtnHwLive').Content = 'Start Live'
        Write-Log 'hardware live stopped'
    } else {
        Update-HardwareLabels
        $script:HwTimer.Start()
        $window.FindName('BtnHwLive').Content = 'Stop Live'
        Write-Log 'hardware live started (2s, stops when you leave this page)'
    }
})
# Game Profiles / Boost / Suspend lists are built lazily by
# Build-GameBoostLists the first time you open the Game Boost page.
$window.FindName('BtnBoostSelected').Add_Click({
    $sel = @($script:GameToggles | Where-Object { $_.Toggle.IsChecked } | ForEach-Object { $_.Exe } | Where-Object { $_ })
    if ($sel.Count -eq 0) { $window.FindName('LblBoostStatus').Text = 'No game selected. Check a game in the Game Profiles list first.'; return }
    Invoke-GameBoostFor -ExeName $sel[0]
})
$window.FindName('BtnBoostAuto').Add_Click({
    if ($null -ne $script:AutoBoostTimer -and $script:AutoBoostTimer.IsEnabled) { Stop-AutoBoost } else { Start-AutoBoost }
})
$window.FindName('NavExtreme').Add_Click({ Show-Panel 'Extreme' })
# (Startup / service lists are built lazily — see Build-ExtremeLists.)
$window.FindName('BtnExtremeRestore').Add_Click({ Invoke-RestorePoint })
$window.FindName('BtnExtremeCheck').Add_Click({ Show-Panel 'Performance' })
$window.FindName('BtnExtremeStartup').Add_Click({ Invoke-ExtremeStartup })
$window.FindName('BtnExtremeServices').Add_Click({ Invoke-ExtremeServices })
$window.FindName('BtnExtremeStorage').Add_Click({ Invoke-ExtremeStorage })
$window.FindName('BtnExtremeReview').Add_Click({ Invoke-ExtremeReview })
$window.FindName('NavGameBoost').Add_Click({ Show-Panel 'GameBoost' })
# (Boost / Suspend lists are built lazily — see Build-GameBoostLists.)
$window.FindName('BtnBoostPreGame').Add_Click({ Invoke-GameBoost -Mode 'PreGame' })
$window.FindName('BtnBoostQuick').Add_Click({ Invoke-GameBoost -Mode 'QuickBoost' })
$window.FindName('BtnBoostRestore').Add_Click({ Restore-GameBoost })
$window.FindName('BtnRTBoost').Add_Click({
    if ($script:RTBoost.Active) { Stop-RealTimeBoost -Reason 'stopped by you' } else { Start-RealTimeBoost }
})
$window.FindName('BtnRTPreview').Add_Click({ Show-RTBoostPreview })
$window.FindName('NavPerformance').Add_Click({ Show-Panel 'Performance' })
$window.FindName('BtnPerfBefore').Add_Click({
    $script:PerfBefore = New-PerfSnapshot
    $window.FindName('LblPerfBefore').Text = Format-PerfSnapshot -Snap $script:PerfBefore -Label 'Before'
    Write-Log "performance Before snapshot: $($window.FindName('LblPerfBefore').Text)"
    Show-PerfComparison
    $statusLabel.Text = 'Before snapshot taken. Run Debloat / Tweaks, then take the After snapshot.'
})
$window.FindName('BtnPerfAfter').Add_Click({
    $script:PerfAfter = New-PerfSnapshot
    $window.FindName('LblPerfAfter').Text = Format-PerfSnapshot -Snap $script:PerfAfter -Label 'After'
    Write-Log "performance After snapshot: $($window.FindName('LblPerfAfter').Text)"
    Show-PerfComparison
    $statusLabel.Text = 'After snapshot taken. See the Difference line below the graphs.'
})
$window.FindName('BtnPerfLive').Add_Click({
    if ($null -eq $script:PerfTimer) {
        $script:PerfTimer = New-Object System.Windows.Threading.DispatcherTimer
        $script:PerfTimer.Interval = [System.TimeSpan]::FromSeconds(1)
        $script:PerfTimer.Add_Tick({ Invoke-PerfTick })
    }
    if ($script:PerfTimer.IsEnabled) {
        $script:PerfTimer.Stop()
        $window.FindName('BtnPerfLive').Content = 'Start Live'
        Write-Log 'performance live stopped'
    } else {
        Invoke-PerfTick
        $script:PerfTimer.Start()
        $window.FindName('BtnPerfLive').Content = 'Stop Live'
        Write-Log 'performance live started (1s, stops when you leave this page)'
    }
})
$window.FindName('BtnPerfClear').Add_Click({
    if ($null -ne $script:PerfTimer -and $script:PerfTimer.IsEnabled) { $script:PerfTimer.Stop() }
    $window.FindName('BtnPerfLive').Content = 'Start Live'
    foreach ($k in @('CPU', 'RAM', 'GPU', 'Disk')) { $script:PerfSamples[$k].Clear() }
    $script:PerfBefore = $null; $script:PerfAfter = $null
    $window.FindName('LblPerfCPU').Text = 'CPU: —'
    $window.FindName('LblPerfRAM').Text = 'RAM: —'
    $window.FindName('LblPerfGPU').Text = 'GPU: —'
    $window.FindName('LblPerfDisk').Text = 'Disk: —'
    $window.FindName('LblPerfBefore').Text = 'Before: not taken yet — click Take Before Snapshot.'
    $window.FindName('LblPerfAfter').Text = 'After: not taken yet.'
    $window.FindName('LblPerfDelta').Text = 'Difference: take both snapshots to compare.'
    foreach ($c in @('CanvasCPU', 'CanvasRAM', 'CanvasGPU', 'CanvasDisk')) {
        $cv = $window.FindName($c); if ($null -ne $cv) { $cv.Children.Clear() }
    }
    Write-Log 'performance cleared'
})
$window.FindName('BtnHomeDebloat').Add_Click({ Show-Panel 'Debloat' })
$window.FindName('BtnHomeTweaks').Add_Click({ Show-Panel 'Tweaks' })
$window.FindName('BtnHomePrivacy').Add_Click({ Show-Panel 'Privacy' })
$window.FindName('BtnHomeInstall').Add_Click({ Show-Panel 'Install' })
$window.FindName('BtnRestore').Add_Click({ Invoke-RestorePoint })
$window.FindName('BtnHomeRestore').Add_Click({ Invoke-RestorePoint })
$window.FindName('BtnHomeUndo').Add_Click({
    Show-Panel 'Log'
    $statusLabel.Text = 'Undoing last changes...'
    Pump-UI
    if (Undo-WinSlimBackup) {
        $statusLabel.Text = 'Undo done — see the Log tab. A restart may be needed.'
    } else {
        $statusLabel.Text = 'Nothing to undo — no backup found.'
    }
    Update-UndoButton
})

$window.FindName('BtnDebloatSafe').Add_Click({
    for ($i = 0; $i -lt $script:DebloatToggles.Count; $i++) {
        $script:DebloatToggles[$i].IsChecked = $script:DebloatApps[$i].Safe
    }
    Update-HomeCounts
})
$window.FindName('BtnDebloatAll').Add_Click({ Set-TogglesChecked $script:DebloatToggles $true })
$window.FindName('BtnDebloatNone').Add_Click({ Set-TogglesChecked $script:DebloatToggles $false })
$window.FindName('BtnDebloatPreview').Add_Click({
    Show-Panel 'Log'
    for ($i = 0; $i -lt $script:DebloatToggles.Count; $i++) {
        if ($script:DebloatToggles[$i].IsChecked) {
            Remove-BloatwareApp -Pattern $script:DebloatApps[$i].Pattern -DisplayName $script:DebloatApps[$i].Name -DryRun
        }
    }
    Write-Log 'preview done — nothing was removed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$window.FindName('BtnDebloatRun').Add_Click({
    Show-Panel 'Log'
    $n = 0
    for ($i = 0; $i -lt $script:DebloatToggles.Count; $i++) {
        if ($script:DebloatToggles[$i].IsChecked) {
            try { Remove-BloatwareApp -Pattern $script:DebloatApps[$i].Pattern -DisplayName $script:DebloatApps[$i].Name }
            catch { Write-Log "failed to remove $($script:DebloatApps[$i].Name): $($_.Exception.Message)" 'WARN' }
            $n++
            $statusLabel.Text = "Removed $n app(s)..."
            Pump-UI
        }
    }
    Write-Log "debloat done ($n selected)"
    # v10: release the Appx package cache — it is only needed while
    # removing apps, and holding it wastes RAM for the rest of the
    # session. It reloads automatically if you run Debloat again.
    $script:AppxCache = $null; $script:ProvCache = $null; $script:AppxCacheLoaded = $false
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    if ($backupFile) { $statusLabel.Text = "Done — $n app(s) processed. Backup saved; Undo on Home reverts it." }
    else { $statusLabel.Text = "Done — $n app(s) processed. See the Log tab." }
})

$window.FindName('BtnTweaksAll').Add_Click({ Set-TogglesChecked $script:TweakToggles $true })
$window.FindName('BtnTweaksNone').Add_Click({ Set-TogglesChecked $script:TweakToggles $false })
$window.FindName('BtnTweaksPreview').Add_Click({
    Show-Panel 'Log'
    for ($i = 0; $i -lt $script:TweakToggles.Count; $i++) {
        if ($script:TweakToggles[$i].IsChecked) {
            Apply-Tweak -Id $script:Tweaks[$i].Id -DryRun
        }
    }
    Write-Log 'preview done — nothing was changed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$window.FindName('BtnTweaksRun').Add_Click({
    Show-Panel 'Log'
    $n = 0
    for ($i = 0; $i -lt $script:TweakToggles.Count; $i++) {
        if ($script:TweakToggles[$i].IsChecked) {
            $tweakId = $script:Tweaks[$i].Id
            try { Apply-Tweak -Id $tweakId }
            catch { Write-Log "failed to apply tweak $tweakId - $($_.Exception.Message)" 'WARN' }
            $n++
            $statusLabel.Text = "Applied $n tweak(s)..."
            Pump-UI
        }
    }
    Write-Log "tweaks done ($n selected)"
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    if ($backupFile) { $statusLabel.Text = "Done — $n tweak(s) applied. Backup saved; Undo on Home reverts it. Some changes need a restart." }
    else { $statusLabel.Text = "Done — $n tweak(s) applied. Some changes need a restart." }
})

$window.FindName('BtnPrivacyAll').Add_Click({ Set-TogglesChecked $script:PrivacyToggles $true })
$window.FindName('BtnPrivacyNone').Add_Click({ Set-TogglesChecked $script:PrivacyToggles $false })
$window.FindName('BtnPrivacyPreview').Add_Click({
    Show-Panel 'Log'
    for ($i = 0; $i -lt $script:PrivacyToggles.Count; $i++) {
        if ($script:PrivacyToggles[$i].IsChecked) {
            Apply-Tweak -Id $script:PrivacyTweaks[$i].Id -DryRun
        }
    }
    Write-Log 'preview done — nothing was changed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$window.FindName('BtnPrivacyRun').Add_Click({
    Show-Panel 'Log'
    $n = 0
    for ($i = 0; $i -lt $script:PrivacyToggles.Count; $i++) {
        if ($script:PrivacyToggles[$i].IsChecked) {
            $tweakId = $script:PrivacyTweaks[$i].Id
            try { Apply-Tweak -Id $tweakId }
            catch { Write-Log "failed to apply tweak $tweakId - $($_.Exception.Message)" 'WARN' }
            $n++
            $statusLabel.Text = "Applied $n privacy setting(s)..."
            Pump-UI
        }
    }
    Write-Log "privacy done ($n selected)"
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    if ($backupFile) { $statusLabel.Text = "Done — $n privacy setting(s) applied. Backup saved; Undo on Home reverts it. Some changes need a restart." }
    else { $statusLabel.Text = "Done — $n privacy setting(s) applied. Some changes need a restart." }
})

$window.FindName('BtnInstallAll').Add_Click({ Set-TogglesChecked $script:InstallToggles $true })
$window.FindName('BtnInstallNone').Add_Click({ Set-TogglesChecked $script:InstallToggles $false })
$window.FindName('BtnInstallPreview').Add_Click({
    Show-Panel 'Log'
    for ($i = 0; $i -lt $script:InstallToggles.Count; $i++) {
        if ($script:InstallToggles[$i].IsChecked) {
            Install-WingetApp -WingetId $script:InstallApps[$i].WingetId -DisplayName $script:InstallApps[$i].Name -DryRun
        }
    }
    Write-Log 'preview done — nothing was installed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$window.FindName('BtnInstallRun').Add_Click({
    Show-Panel 'Log'
    $n = 0
    for ($i = 0; $i -lt $script:InstallToggles.Count; $i++) {
        if ($script:InstallToggles[$i].IsChecked) {
            $a = $script:InstallApps[$i]
            try { Install-WingetApp -WingetId $a.WingetId -DisplayName $a.Name }
            catch { Write-Log "failed to install $($a.Name): $($_.Exception.Message)" 'WARN' }
            $n++
            $statusLabel.Text = "Installed $n app(s)..."
            Pump-UI
        }
    }
    Write-Log "install done ($n selected)"
    $statusLabel.Text = "Done — $n app(s) processed. See the Log tab."
})

$window.FindName('BtnDiscordAll').Add_Click({ Set-TogglesChecked $script:DiscordToggles $true })
$window.FindName('BtnDiscordNone').Add_Click({ Set-TogglesChecked $script:DiscordToggles $false })
$window.FindName('BtnDiscordPreview').Add_Click({
    Show-Panel 'Log'
    for ($i = 0; $i -lt $script:DiscordToggles.Count; $i++) {
        if ($script:DiscordToggles[$i].IsChecked) {
            Apply-DiscordTweak -Id $script:DiscordTweaks[$i].Id -DryRun
        }
    }
    Write-Log 'preview done — nothing was changed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$window.FindName('BtnDiscordRun').Add_Click({
    Show-Panel 'Log'
    $wasRunning = Stop-Discord
    $n = 0
    for ($i = 0; $i -lt $script:DiscordToggles.Count; $i++) {
        if ($script:DiscordToggles[$i].IsChecked) {
            $id = $script:DiscordTweaks[$i].Id
            try { Apply-DiscordTweak -Id $id }
            catch { Write-Log "failed to apply Discord fix $id - $($_.Exception.Message)" 'WARN' }
            $n++
            $statusLabel.Text = "Applied $n Discord fix(es)..."
            Pump-UI
        }
    }
    Write-Log "discord fixes done ($n selected)"
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    if ($wasRunning) { Start-Discord | Out-Null }
    if ($backupFile) { $statusLabel.Text = "Done — $n Discord fix(es) applied. Backup saved; Undo on Home reverts the settings. Discord is restarting." }
    else { $statusLabel.Text = "Done — $n Discord fix(es) applied. Discord is restarting." }
    Update-DiscordStats
})
$window.FindName('BtnDiscordRestart').Add_Click({
    $statusLabel.Text = 'Restarting Discord...'
    Pump-UI
    Stop-Discord | Out-Null
    Start-Discord | Out-Null
    Start-Sleep -Seconds 2
    Update-DiscordStats
    $statusLabel.Text = 'Discord restarted — see the Log tab.'
})
$window.FindName('BtnDiscordRefresh').Add_Click({ Update-DiscordStats })

$window.FindName('NavUpdates').Add_Click({ Show-Panel 'Updates' })
$window.FindName('BtnUpdatesPreview').Add_Click({
    Show-Panel 'Log'
    Apply-UpdateProfile -Profile 'Recommended' -DryRun
    Apply-UpdateProfile -Profile 'Default' -DryRun
    Apply-UpdateProfile -Profile 'Disable' -DryRun
    Write-Log 'preview done — nothing was changed'
    $statusLabel.Text = 'Preview done — see the Log tab.'
})
$window.FindName('BtnUpdatesRecommended').Add_Click({
    Show-Panel 'Log'
    try { Apply-UpdateProfile -Profile 'Recommended' } catch { Write-Log "failed to apply Recommended update profile - $($_.Exception.Message)" 'WARN' }
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    Update-UpdatesStatus
    if ($backupFile) { $statusLabel.Text = 'Recommended profile applied. Backup saved; Undo on Home reverts the settings. Restart Windows for it to take full effect.' }
    else { $statusLabel.Text = 'Recommended profile applied. Restart Windows for it to take full effect.' }
})
$window.FindName('BtnUpdatesDefault').Add_Click({
    Show-Panel 'Log'
    try { Apply-UpdateProfile -Profile 'Default' } catch { Write-Log "failed to restore Windows Default update profile - $($_.Exception.Message)" 'WARN' }
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    Update-UpdatesStatus
    if ($backupFile) { $statusLabel.Text = 'Windows Default restored. Backup saved; Undo on Home reverts the settings. Restart Windows for it to take full effect.' }
    else { $statusLabel.Text = 'Windows Default restored. Restart Windows for it to take full effect.' }
})
$window.FindName('BtnUpdatesDisable').Add_Click({
    Show-Panel 'Log'
    try { Apply-UpdateProfile -Profile 'Disable' } catch { Write-Log "failed to apply Disable Updates profile - $($_.Exception.Message)" 'WARN' }
    $backupFile = Save-WinSlimBackup
    Update-UndoButton
    Update-UpdatesStatus
    if ($backupFile) { $statusLabel.Text = 'Updates DISABLED. Backup saved; Undo on Home reverts the settings (deleted download files cannot be restored). Use Restore Defaults to re-enable updates.' }
    else { $statusLabel.Text = 'Updates DISABLED. Use Restore Defaults to re-enable updates.' }
})
# v10: if Real-Time Boost is running when the window closes, restore
# the game and resume the suspended apps instead of leaving them
# boosted / suspended. The timers also stop with the dispatcher.
$window.Add_Closed({
    if ($script:RTBoost.Active) { Stop-RealTimeBoost -Reason 'WinSlim closed' }
    if ($null -ne $script:AutoBoostTimer -and $script:AutoBoostTimer.IsEnabled) { $script:AutoBoostTimer.Stop() }
})

Show-Panel 'Home'
Update-HomeCounts
Update-UndoButton
Update-DiscordStats
Update-UpdatesStatus
try {
    [void]$window.ShowDialog()
} catch {
    # v10.4: a crash inside the window used to vanish leaving only a
    # one-line console error, which never says which property or line
    # failed. Save the full details to the log file so the exact cause
    # can be found and fixed.
    $err = $_
    try {
        # Walk the whole inner-exception chain: depending on how the
        # error surfaces, the property error can sit one or two levels
        # deep, and the first message alone never names the property.
        $msgs = @()
        $ex = $err.Exception
        while ($null -ne $ex) {
            $msgs += $ex.Message
            $ex = $ex.InnerException
        }
        $inv = $err.InvocationInfo
        $errLine = if ($null -ne $inv) { "line $($inv.ScriptLineNumber): $($inv.Line)" } else { 'line unknown' }
        $detail = @(
            "WinSlim crashed: $($msgs -join ' | ')"
            "Script stack: $($err.ScriptStackTrace)"
            "Error at $errLine"
        ) -join "`r`n"
        Add-Content -Path $script:LogFile -Value $detail -ErrorAction SilentlyContinue
        Write-Host "WinSlim crashed — details saved to $($script:LogFile)" -ForegroundColor Red
        if ($msgs.Count -gt 1) { Write-Host "Inner error: $($msgs[1])" -ForegroundColor Red }
    } catch { }
}
Write-Log 'WinSlim closed'

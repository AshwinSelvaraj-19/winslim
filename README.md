# WinSlim — Windows 10 / 11 Debloat & Tweaks Tool

A single-file PowerShell tool with a dark, modern window: a sidebar
(Home, Debloat, Tweaks, Install, Log) and toggle switches for everything.
Pick what you want, click Run, and it does it — with a log of everything.

WinSlim prints a big magenta **WIN** banner in the PowerShell console while the window loads (v5.2), then the dark sidebar window opens. The console stays open behind WinSlim while it runs — that's normal, it is the window WinSlim runs inside.

## What it does

| Tab | What it does |
|---|---|
| **Debloat** | Removes preinstalled bloatware apps (3D Viewer, Skype, Groove Music, Maps, Weather, News, Candy Crush, Spotify, TikTok, Instagram, Facebook, Disney+, … — 29 apps listed, 23 pre-checked as safe). Xbox apps, Mail & Calendar and Clipchamp are listed but **off** by default. |
| **Tweaks** | 71 switches in groups — Performance & Visual (faster UI response, no animations, best-performance effects, no transparency), Power (high performance plan, fast startup off, HPET off, Power Throttling off), Gaming (Game Mode + GPU scheduling), Privacy (no Bing web search in Start, Widgets off, Copilot off, Recall off, typing data off, feedback off, shared experiences off, telemetry tasks off, plus Office/browser/Defender telemetry off, SmartScreen off, clipboard history off, biometrics off), Network (Wi-Fi Sense off, Teredo off, Cloudflare DNS, Nagle off), Updates (auto-updates off, drivers excluded, Store updates off, UTC time), System (startup delay off), Services (telemetry services, SysMain, Search indexing, Print Spooler, Fax, Xbox Live, Bluetooth, NVIDIA telemetry), Cleanup (temp files, Update cache, Recycle Bin, flush DNS) — plus the original 25 (telemetry, Start ads, background apps, ad ID, Activity History, Cortana, file extensions, location, OneDrive uninstall, hibernation, Game DVR, dark mode) and the 12 FPS tweaks from the verified Downloads.rar pack. 27 are on by default; the risky ones (auto-updates off, SmartScreen off, Print Spooler, Teredo) stay off until you pick them. |
| **Install** | Installs common apps with winget: VS Code, Git, 7-Zip, Windows Terminal (pre-checked), plus Chrome, Firefox, Python, VLC, Notepad++, Discord, Steam, PowerToys. |
| **Discord** | RAM saver for Discord (it's Electron — a browser in disguise — so it will never be tiny, but these trim the fat): Hardware Acceleration off (settings.json), clear the Cache / Code Cache / GPUCache folders, and stop Discord starting with Windows. Shows Discord's live RAM use in MB, has a Restart Discord button (a restart clears the memory Discord leaks over time), and backs up settings.json so Undo restores it. Also lists the in-app toggles WinSlim can't flip because they are account settings, not files: Game Overlay off, GIF autoplay off + animated emoji off + Reduced Motion on, unnecessary notifications off, activity sharing off, Developer Mode off if unused. Hardware Acceleration is worth testing both ways (OFF usually wins, but compare Task Manager with it ON and OFF). |
| **Log** | Live log of everything the tool did. Also saved to `%TEMP%\WinSlim\winslim-<date>-<time>.log`. |

## How to run it

1. Copy `WinSlim.ps1` to your Windows PC.
2. Right-click it → **Run with PowerShell**, or open PowerShell **as Administrator** and run `.\WinSlim.ps1`.
3. Click **Create Restore Point** first.
4. Click **Preview** on any tab to see what WOULD happen, without changing anything.
5. Tick what you want, click the Run button on that tab.

One-liner (once this file is pushed to a GitHub repo, using its raw URL):

```powershell
irm https://raw.githubusercontent.com/xi3ju/winslim/main/WinSlim.ps1 | iex
```

## Undo

WinSlim records the original value of everything it changes, so you can put it back.

- **How it works:** every time you click Remove / Apply, WinSlim first saves the original registry values, service startup types, DNS servers, power plan and HPET setting into a backup file (`%TEMP%\WinSlim\backup-<date>-<time>.json`). Then it makes the changes.
- **To undo:** Home tab → **Undo Last Changes**. It restores the latest backup and tells you in the Log what it put back and what it skipped.
- **What undo restores:** registry tweaks, services (startup type + running state), DNS servers, power plan, HPET, memory compression.
- **What undo does NOT restore:** removed apps — those need a reinstall from the Microsoft Store (Undo lists exactly which ones to reinstall), and deleted files — temp files, Update cache and the Recycle Bin are gone for good.
- **Restore Point is separate:** the Create Restore Point button is still there and still worth clicking first — it's Windows' own safety net, on top of Undo.

## Safety

- Must run as Administrator — it tells you if you are not, and disables the Run buttons.
- **Create a restore point before you change anything** (button at the top).
- Every action checks first (an app that is already gone is skipped), so running WinSlim twice is safe.
- Nothing is downloaded except the apps you choose on the Install tab (via winget).
- Removed apps can be reinstalled from the Microsoft Store; use Undo (Home tab) to revert tweaks and services.

## Verified so far

- PowerShell parser: 0 syntax errors (checked with PowerShell 7.4.6).
- Logic smoke-tested: 29 debloat apps / 71 tweaks / 12 install apps load correctly; dry-run paths for remove / tweak / install all log correctly; missing Appx commands are handled gracefully instead of crashing; every tweak Id has a matching handler (dispatch test).
- Undo flow tested on the sandbox: backup JSON is written on a run and Undo reads it back, restores registry values (including Copy/Move To default values), skips missing services/commands cleanly, and lists removed apps for Store reinstall. The actual restore on real Windows still needs one run on her PC.
- v3.1 (2026-12-05) came from a merged pull request (#1) by AshwinSelvaraj-19: canonical timeout values, Copy/Move To default-value fix, OneDrive SysWOW64 path, exit-code checks on powercfg/bcdedit/netsh/ipconfig, DNS skipping virtual/VPN adapters, clean-temp no longer deleting WinSlim's own log folder, cached Appx lookups, and 3 new opt-in tweaks (startup delay, Power Throttling off, Nagle off). v4 rebased the Undo feature on top of it.
- v5 Discord tab tested on the sandbox with a fake Discord install: settings.json edits (HARDWARE_ACCELERATION + OPEN_ON_STARTUP → false, other keys preserved), all 3 cache folders deleted, backup JSON written, and Undo restoring the original settings.json. Also fixed a real StrictMode bug found by that test: Add-MiscBackup read a possibly-missing hashtable key as a property and threw, silently skipping the backup (and the tweak) on the second command-based tweak — now dedupes with ContainsKey. The Discord tab itself (WPF render, real Discord on Windows) still needs one run on her PC.
- Two real bugs found and fixed during testing: (1) `$keys.Count` throws under StrictMode when no service key matches — now `@($keys).Count`; (2) `Set-ItemProperty` cannot write a DWORD above 0x7FFFFFFF, so NetworkThrottlingIndex (0xFFFFFFFF) goes through the .NET registry API.
- One failure in one tweak no longer stops the rest — each item is wrapped so a failure is logged and the run continues.
- **Not yet tested on real Windows** — the new dark window (WPF) needs one run on a Windows 10/11 PC to confirm it renders and the toggles work. Run Preview first. (v1's plain window did run on Pooja's PC on 2026-12-05 and worked — the new look is the only untested part.)

## The FPS pack (Downloads.rar, 2026-12-05)

Pooja uploaded a 14-file Windows 10 FPS-optimization pack; 11 files were read
and verified clean (no malware — only registry/power tweaks), and their exact
values were folded into the Tweaks tab above. Three files were left OUT because
the archive is damaged there and their contents could not be read: Disable
HIPM/DIPM HDD Parking, Disable USB Idle, and Disable Network Throttling. (The
network-throttling setting itself is still included — it also appears in the
verified "Increase Responsiveness" file.) One conflict was resolved: "Fps
optimization.reg" sets SystemResponsiveness=1 while "Increase
Responsiveness.reg" sets it to 0 — the FPS value (1) wins, and the
responsiveness entry skips that key.

## Tracen note

Local PowerShell tool, no network calls of its own (only winget, when you choose
to install something). What applies: idempotent actions (safe to re-run),
logging of every action, restore point before changes, no silent failures
(warnings are logged). What does not apply: rate limiting / circuit breaker /
queues — there is no service to call; CI/Docker do not fit a one-file
Windows GUI script.

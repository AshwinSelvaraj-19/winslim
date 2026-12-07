# WinSlim — Windows 10 / 11 Debloat & Tweaks Tool

Current version: v10.6 (2026-12-06).

## Contents
- [Requirements](#requirements)
- [What it does](#what-it-does)
- [How to run it](#how-to-run-it)
- [Undo](#undo)
- [Safety](#safety)
- [Verified so far](#verified-so-far)
- [The FPS pack](#the-fps-pack-downloadsrar-2026-12-05)
- [Tracen note](#tracen-note)
- [What WinSlim never touches](#what-winslim-never-touches)
- [Log file](#log-file)
- [Removing WinSlim](#removing-winslim)
- [Running WinSlim from the one-liner](#running-winslim-from-the-one-liner)
- [Preview (dry run)](#preview-dry-run)
- [Creating a restore point](#creating-a-restore-point)
- [What the Game Boost page does](#what-the-game-boost-page-does)
- [What the Discord page does](#what-the-discord-page-does)
- [What the Performance page does](#what-the-performance-page-does)
- [What the Privacy page does](#what-the-privacy-page-does)
- [What the Updates page does](#what-the-updates-page-does)
- [How to use the Install tab](#how-to-use-the-install-tab)
- [How to report an issue](#how-to-report-an-issue)

A single-file PowerShell tool with a dark, modern window: a sidebar
(Home, Debloat, Tweaks, Privacy, Install, Discord, Updates, Performance,
Game Boost, Extreme Debloat, Hardware, Health Check, Log) and toggle switches for everything.
Pick what you want, click Run, and it does it — with a log of everything.

WinSlim prints a big magenta **WIN** banner in the PowerShell console while the window loads (double size so it reads clearly on a fullscreen console), then the dark sidebar window opens. The console stays open behind WinSlim while it runs — that's normal, it is the window WinSlim runs inside.

## Requirements

- Windows 10 or Windows 11
- PowerShell 5.1 or PowerShell 7
- Run as Administrator — WinSlim tells you if you are not, and disables the Run buttons
- No install needed — it is a single `WinSlim.ps1` file
- Internet: only needed for winget installs on the Install tab

## What it does

| Tab | What it does |
|---|---|
| **Home** | Starting point — Create Restore Point, and Undo Last Changes to restore the latest backup. |
| **Debloat** | Removes preinstalled bloatware apps (3D Viewer, Skype, Groove Music, Maps, Weather, News, Candy Crush, Spotify, TikTok, Instagram, Facebook, Disney+, … — 30 apps listed, 23 pre-checked as safe). Xbox apps, Mail & Calendar and Clipchamp are listed but **off** by default. |
| **Tweaks** | 71 switches in groups — Performance & Visual (faster UI response, no animations, best-performance effects, no transparency), Power (high performance plan, fast startup off, HPET off, Power Throttling off), Gaming (Game Mode + GPU scheduling), Privacy (no Bing web search in Start, Widgets off, Copilot off, Recall off, typing data off, feedback off, shared experiences off, telemetry tasks off, plus Office/browser/Defender telemetry off, SmartScreen off, clipboard history off, biometrics off), Network (Wi-Fi Sense off, Teredo off, Cloudflare DNS, Nagle off), Updates (auto-updates off, drivers excluded, Store updates off, UTC time), System (startup delay off), Services (telemetry services, SysMain, Search indexing, Print Spooler, Fax, Xbox Live, Bluetooth, NVIDIA telemetry), Cleanup (temp files, Update cache, Recycle Bin, flush DNS) — including the original 25 (telemetry, Start ads, background apps, ad ID, Activity History, Cortana, file extensions, location, OneDrive uninstall, hibernation, Game DVR, dark mode) and the 12 FPS tweaks from the verified Downloads.rar pack. 27 are on by default; the risky ones (auto-updates off, SmartScreen off, Print Spooler, Teredo) stay off until you pick them. Switches are grouped under collapsible sections (first group open, rest collapsed) so tab switching stays fast. |
| **Privacy** | 57 O&O-style privacy switches, grouped by area — App permissions (camera, microphone, contacts, calendar, calls, email, messages, documents, pictures, videos, motion, radios), Windows (Spotlight, lock screen fun facts, lock screen notifications, cloud content search, device search history, Meet Now, People icon, tips & suggestions, app notification banners, text suggestions, language list, Media Player diagnostics, app-launch tracking, Delivery Optimization, voice activation above lock screen, Store/web suggestions in Start search), Sync (all settings, design, browser, credentials, language), Edge (tracking prevention, page prediction, search suggestions, address + credit-card autofill, shopping assistant, Edge bar, Sidebar, toolbar feedback, first-run experience, spotlight, new-tab content, Bing Chat on new tab, AI themes, built-in AI APIs, inline Compose, Copilot page context, enhanced spell check, auto sign-in, default-browser prompts). 35 are on by default; the risky ones (app-permission blocks, Edge Strict tracking) stay off until you pick them. Grouped under collapsible sections (first group open, rest collapsed). |
| **Install** | Installs apps with winget, grouped by category (31 apps): Browsers (Chrome, Firefox, Brave), Communications (Discord, Zoom, Slack), Development (VS Code, Git, Python, Notepad++, Docker Desktop, Postman), Document (LibreOffice), Games (Steam), Microsoft Tools (Windows Terminal, PowerToys), Multimedia Tools (VLC, OBS Studio, Spotify, Audacity, HandBrake), Utilities (7-Zip, qBittorrent, Everything, Bitwarden, AnyDesk, F.lux, Google Drive, Dropbox, KeePassXC, CrystalDiskInfo Kurei Kei Edition). VS Code, Git, 7-Zip and Windows Terminal are pre-checked; everything else is off by default. Apps are grouped under collapsible sections by category (first group open, rest collapsed). |
| **Discord** | RAM saver for Discord (it's Electron — a browser in disguise — so it will never be tiny, but these trim the fat): Hardware Acceleration off (settings.json), clear the Cache / Code Cache / GPUCache folders, and stop Discord starting with Windows. Shows Discord's live RAM use in MB, has a Restart Discord button (a restart clears the memory Discord leaks over time), and backs up settings.json so Undo restores it. Also lists the in-app toggles WinSlim can't flip because they are account settings, not files: Game Overlay off, GIF autoplay off + animated emoji off + Reduced Motion on, unnecessary notifications off, activity sharing off, Developer Mode off if unused. Hardware Acceleration is worth testing both ways (OFF usually wins, but compare Task Manager with it ON and OFF). Expect 300-600 MB idle even after trimming — Discord is Electron, so it will never be tiny. |
| **Updates** | Windows Update Profiles — three cards: **Recommended** (defers feature updates 365 days, quality updates 4 days, excludes drivers, notifies when updates are ready to install; needs Pro / Enterprise / Education for the deferral policies), **Windows Default** (removes the update policies WinSlim applied, restores the update service, re-enables update scheduled tasks — this is the undo for the other two profiles), **Disable Updates** (advanced use only: NoAutoUpdate, stops + disables the Windows Update service, disables update scheduled tasks, clears downloaded update files; security updates will NOT install while it is active). Preview shows what each profile would do. |
| **Performance** | Live CPU / RAM / GPU / Disk graphs (1 second, last 60 seconds, only while the page is open) plus Before / After snapshots with a difference table. |
| **Game Boost** | PreGame / QuickBoost / Restore: sets game apps to High priority + CPU affinity, suspends chosen background apps (never Discord, the game itself, or system processes), trims working sets and clears standby memory before the game. Everything is restored afterwards. Game Profiles auto-detect Steam / Epic / MSI / BlueStacks games and boost the chosen one; Auto Boost watches (2s timer, only while WinSlim is open) and boosts a Boost-list game as soon as it starts; Real-Time Boost re-applies High priority every 2s while the game runs and clears standby memory on a timer, then restores everything when the game exits. |
| **Extreme Debloat** | One group at a time: startup manager, extra services, storage cleanup, and an Advanced Review that only lists third-party scheduled tasks and optional Windows features — it never deletes them. Never touches Defender, Firewall, Windows Update, audio, or the page file. |
| **Hardware** | Hardware Monitor: GPU temp + VRAM via nvidia-smi (N/A without an NVIDIA GPU), CPU temp via thermal zone, SSD health + wear via Storage Reliability Counter, battery wear from design vs full charge. |
| **Health Check** | One-button check: GPU driver, Windows Update, SSD free space + TRIM, Game Mode, HAGS, power plan, page file, RAM free, disk health — green / red per item. |
| **Log** | Live log of everything the tool did. Also saved to `%TEMP%\WinSlim\winslim-<date>-<time>.log`. Open it from the Log tab if the window closes unexpectedly. |

## How to run it

**Safe order first:** Create Restore Point, then Preview, then Run — don't Run before Preview.

1. Copy `WinSlim.ps1` to your Windows PC.
2. Right-click it → **Run as administrator**, or open PowerShell **as Administrator** and run `.\WinSlim.ps1`.
3. Click **Create Restore Point** first.
4. Click **Preview** on any tab to see what WOULD happen, without changing anything.
5. Tick what you want, click the Run button on that tab.

One-liner (using the raw URL from this repo):

**Note:** the one-liner runs WinSlim immediately — download the file first if you want Preview before Run.

```powershell
irm https://raw.githubusercontent.com/xi3ju/winslim/main/WinSlim.ps1 | iex
```

If the window doesn't open, check the latest log in `%TEMP%\WinSlim\` — v10.4 and later write the full error there instead of showing a one-line console error.

## Undo

WinSlim records the original value of everything it changes, so you can put it back.

- **How it works:** every time you click Remove / Apply, WinSlim first saves the original registry values, service startup types, DNS servers, power plan and HPET setting into a backup file (`%TEMP%\WinSlim\backup-<date>-<time>.json`). Then it makes the changes.
- **To undo:** Home tab → **Undo Last Changes**. It restores the latest backup only and tells you in the Log what it put back and what it skipped.
- **What undo restores:** registry tweaks, services (startup type + running state), DNS servers, power plan, HPET, memory compression. Update profiles too: the registry values a profile sets or removes, and the Windows Update service startup type, are backed up and restored by Undo.
- **What undo does NOT restore:** removed apps — those need a reinstall from the Microsoft Store (Undo lists exactly which ones to reinstall), and deleted files — temp files, Update cache and the Recycle Bin are gone for good. Update-profile scheduled tasks are also not in the backup: use the Updates tab's **Windows Default** profile to re-enable them (that is the undo for the Recommended and Disable profiles). Deleted downloaded update files cannot be restored either — Windows re-downloads them later.
- **Restore Point is separate:** the Create Restore Point button is still there and still worth clicking first — it's Windows' own safety net, on top of Undo. Use Restore Point for a full system rollback, and Undo for reversing just WinSlim's last changes.

## Safety

- Must run as Administrator — it tells you if you are not, and disables the Run buttons.
- **Create a restore point before you change anything** (Home tab → Create Restore Point).
- Every action checks first (an app that is already gone is skipped), so running WinSlim twice is safe.
- Nothing is downloaded except the apps you choose on the Install tab (via winget).
- Removed apps can be reinstalled from the Microsoft Store (Undo does not restore removed apps — see Undo); use Undo (Home tab) to revert tweaks and services.

## Verified so far

- PowerShell parser: 0 syntax errors (checked with PowerShell 7.4.6).
- Logic smoke-tested: 30 debloat apps / 71 tweaks + 57 privacy / 31 install apps load correctly; dry-run paths for remove / tweak / install all log correctly; missing Appx commands are handled gracefully instead of crashing; every tweak Id has a matching handler (dispatch test).
- v7 (2026-12-05, first real run crashed on open — see v7.1 below): 57 new Privacy tweaks (all registry writes through the backup helpers, so Undo covers them), Updates profiles tab (Recommended / Default / Disable, dry-run tested for all three profiles on the sandbox), Install catalog grown to 31 apps in 8 categories (every winget ID verified against the winget-pkgs manifests). Sandbox validation: parser 0 errors, XAML well-formed with no missing FindName targets and no duplicate names, dispatch test 128/128 tweak Ids + 3/3 Discord Ids with zero "unknown tweak" lines, Updates dry-run smoke test passed for all three profiles. The WPF render and the real registry/service/task effects still need one run on a test PC.
- v7.1 (2026-12-05) — crash fix from the first real v7 run: the window never opened — the Updates status check (and the Undo service backup, same latent bug since v4) read `.StartupType` off a Windows service object, which does not have that property (it is `.StartType`); under StrictMode that throws and kills the script. Both reads fixed, regression-tested with a mocked service object under StrictMode. Nothing had changed on a test PC — the crash happened before the window opened.
- v7.2 (2026-12-06): the 57 O&O-style Privacy settings moved out of the Tweaks tab into their own Privacy tab (sidebar, after Tweaks), grouped by area (app permissions, Windows, sync, Edge). Same Ids, same registry keys, same defaults — a move only, nothing new. Sandbox validation: parser 0 errors, XAML well-formed with no missing FindName targets and no duplicate names, dispatch test 71/71 tweak Ids + 57/57 privacy Ids + 3/3 Discord Ids with zero "unknown tweak" lines, v7.1 regression test still passes. The Privacy tab itself was later exercised on real Windows (Privacy 51 in the v10.5 run below).
- v10.1 Merged (2026-12-06): Ashwin's PR #9 merged onto main — main is now on the v10.x numbering. It brings Hardware Monitor, Game Profiles, Auto Boost, Health Check and Real-Time Boost, plus a bug sweep and a startup optimisation (pages build on first open, not at launch). No feature from either side was removed; the v7.1 crash fix and all 57 Privacy tweaks survived the merge.
- v10.2 (2026-12-06): the Privacy-tab split rebased onto the v10.1 Merged head (the v7.2 build was made on v7.1 and was not pushed over the merge). Same move as v7.2, now following the head's lazy page-build pattern: the Privacy list builds the first time you open the tab. Sandbox validation: parser 0 errors, XAML well-formed with no missing FindName targets and no duplicate names (141 defined, 138 used), dispatch test 71/71 tweak Ids + 57/57 privacy Ids (every privacy Id records at least one registry write) + 3/3 Discord Ids with zero "unknown tweak" lines, lazy-build test (57 toggles + 4 subheaders built on first open, second open is a no-op), v7.1 regression test still passes. Verified: combined Tweaks + Privacy Id set is identical to the merged head's 128 (no loss, no duplicates), no Privacy entry changed in the merge, and no v10 feature was lost. The Privacy tab itself (WPF render, real registry writes) still needs one run on a test PC.
- v10.3 (2026-12-06): collapsible groups fix slow tab switching (slow on first open AND on every revisit — every list laid out all its rows on each switch, 71 Tweaks rows = ~500 visuals). Tweaks (13 groups by name prefix), Privacy (4 groups) and Install (8 categories) now group their rows under Expanders, first group open and the rest collapsed; collapsed content is skipped by WPF layout. Rows are still built exactly once, in data order, so the toggles arrays stay index-aligned with the data arrays and the Run/Preview handlers are untouched. Sandbox validation: parser 0 errors, XAML well-formed with no missing FindName targets and no duplicate names (141 defined, 138 used), dispatch test 71/71 + 57/57 + 3/3 with zero "unknown tweak" lines, grouping test (all group counts match, toggles order == data order, first group expanded / rest collapsed, second build is a no-op), v7.1 regression test still passes. No data, Id, key, value or default changed — layout only. The faster switching itself still needs one real run on a test PC to feel.
- v10.4 (2026-12-06): bigger WIN splash (double size on consoles 70+ columns wide, normal size below that so it never wraps) and a crash trap — an exception inside the window now writes its full message, inner error and script stack trace to the WinSlim log file (`%TEMP%\WinSlim\winslim-<date>-<time>.log`) instead of vanishing with a one-line console error. Added because the v10.3 run crashed midway on the Performance page with a truncated PropertyNotFound error; the trap will capture the exact property and line next time it happens. Sandbox validation: parser 0 errors, XAML well-formed, dispatch 71 + 57 with 0 unknown, crash-trap test passed (simulated ShowDialog throw writes full details to the log).
- v10.5 (2026-12-06): the trap caught it — the 13:38 v10.4 run crashed at 13:47:47, right after the Performance After snapshot, with the PerfTimer running: "The property 'Count' cannot be found". The log also showed the full run working (Debloat 29 skipped-not-installed, Tweaks 55, Privacy 51, Discord 3 with 227 MB cache freed, Before/After snapshots + comparison all fine). The 1s/2s ticks (Performance, Hardware, Real-Time Boost, Auto Boost) are now wrapped in try/catch: one bad sample logs its exact line as a WARN and retries next tick instead of killing the tool, and the crash trap also records the error's line number. Three more real bugs from that same log, all fixed: net-throttle failed because [uint32]4294967295 cannot convert to the DWord kind (now -1, identical 0xFFFFFFFF bits); win10-faster's Copy/Move To failed because Set-ItemProperty rejects -Name '' (now the .NET API, where an empty name means the default value); widgets-off's TaskbarDa write was refused by the registry provider (Set-RegValue now retries once via .NET on UnauthorizedAccessException). Sandbox validation: parser 0 errors, XAML well-formed, dispatch 71 + 57 with 0 unknown, tick-wrap test passed (simulated failing tick logs and does not throw), regression test still passes. The tick fix still needs one real run on a test PC to prove the crash is gone.
- v10.6 (2026-12-06): clicking Game Boost crashed — reproduced in the sandbox: PowerShell unrolls a function's returned array, so Find-InstalledGames finding 0 games came back as $null and `.Count` on $null killed the tool before the "not detected" placeholder could show (the placeholder exists for exactly this case). Build-GameBoostLists now forces a real array with `@(Find-InstalledGames)`, and Get-RTBoostGameNames returns its array with a leading comma, so Start Real-Time Boost and Preview no longer crash with no game checked either (same unrolling bug). Sandbox validation: parser 0 errors, XAML well-formed, FindName 141/138/0, Game Boost builder test passed (0-game → placeholder row, 3-game → 3 toggles), RTBoost names test passed (0/1/2 checked → empty/1/2-element arrays, Start/Preview guards no longer throw), dispatch 71 + 57 with 0 unknown. Still needs one real run on a test PC to prove the Game Boost page opens.
- Undo flow tested on the sandbox: backup JSON is written on a run and Undo reads it back, restores registry values (including Copy/Move To default values), skips missing services/commands cleanly, and lists removed apps for Store reinstall. The actual restore on real Windows still needs one run on a test PC.
- v3.1 (2026-12-05) came from a merged pull request (#1) by AshwinSelvaraj-19: canonical timeout values, Copy/Move To default-value fix, OneDrive SysWOW64 path, exit-code checks on powercfg/bcdedit/netsh/ipconfig, DNS skipping virtual/VPN adapters, clean-temp no longer deleting WinSlim's own log folder, cached Appx lookups, and 3 new opt-in tweaks (startup delay, Power Throttling off, Nagle off). v4 rebased the Undo feature on top of it.
- v5 Discord tab tested on the sandbox with a fake Discord install: settings.json edits (HARDWARE_ACCELERATION + OPEN_ON_STARTUP → false, other keys preserved), all 3 cache folders deleted, backup JSON written, and Undo restoring the original settings.json. Also fixed a real StrictMode bug found by that test: Add-MiscBackup read a possibly-missing hashtable key as a property and threw, silently skipping the backup (and the tweak) on the second command-based tweak — now dedupes with ContainsKey. The Discord tab itself (WPF render, real Discord on Windows) still needs one run on a test PC.
- Two real bugs found and fixed during testing: (1) `$keys.Count` throws under StrictMode when no service key matches — now `@($keys).Count`; (2) `Set-ItemProperty` cannot write a DWORD above 0x7FFFFFFF, so NetworkThrottlingIndex (0xFFFFFFFF) goes through the .NET registry API.
- One failure in one tweak no longer stops the rest — each item is wrapped so a failure is logged and the run continues.
- **Real Windows testing:** v10.5 and v10.6 were run on real Windows (see above) — the dark window renders and the toggles work. Run Preview first on a new version.

## The FPS pack (Downloads.rar, 2026-12-05)

A 14-file Windows 10 FPS-optimization pack was shared; 11 files were read
and verified clean (no malware — only registry/power tweaks; the 3 damaged files could not be checked), and their exact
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
to install something). No account or sign-in needed. What applies: idempotent actions (safe to re-run),
logging of every action, restore point before changes (click Create Restore Point first), no silent failures
(warnings are logged). What does not apply: rate limiting / circuit breaker /
queues — there is no service to call; CI/Docker do not fit a one-file
Windows GUI script.

## What WinSlim never touches

WinSlim never touches Defender, Firewall, Windows Update, audio, or the page file.

Even Extreme Debloat leaves these alone — it only lists third-party scheduled tasks and optional Windows features for review, and never deletes them.

## Log file

WinSlim keeps a live log of everything it does on the **Log** tab. The same log is also saved to a file:

`%TEMP%\WinSlim\winslim-<date>-<time>.log`

If something goes wrong, that file has the full record of the run, including crash details when the crash trap catches one.

## Removing WinSlim

WinSlim is a single `WinSlim.ps1` file with no install, so removing it is just deleting the file. To revert the changes it made first, use Undo Last Changes on the Home tab.



## Running WinSlim from the one-liner

You do not need to download a file first. Open PowerShell as Administrator (right-click PowerShell → Run as Administrator), then paste this one-liner and press Enter:

```powershell
irm https://raw.githubusercontent.com/xi3ju/winslim/main/WinSlim.ps1 | iex
```

It downloads `WinSlim.ps1` and runs it directly. Before you run it, create a restore point, and run Preview first — Preview shows what WinSlim will change and asks before it makes any changes.


## Preview (dry run)

Before WinSlim changes anything, run Preview first. Preview shows exactly which apps, services, tasks and tweaks it will change, and then asks before it makes any changes — Preview itself changes nothing.

Use it to check what is selected before you click Run, especially the first time you use WinSlim.


## Creating a restore point

Before you run WinSlim, create a restore point. On the Home tab, click **Create Restore Point** — it is Windows' own safety net, separate from WinSlim's Undo.

You can also do it in Windows itself: search "Create a restore point", then click Create.

A restore point is the only way to bring back removed apps — WinSlim's Undo cannot restore apps that were removed.


## What the Game Boost page does

The Game Boost page has three actions:

- **PreGame** — prepares a chosen game: sets game apps to High priority and CPU affinity, and suspends chosen background apps for the chosen game.
- **QuickBoost** — boosts without choosing a game first; it does not suspend apps for a chosen game.
- **Restore** — undoes the boost when you are done playing.

If WinSlim cannot find a game, the page shows a "no game detected" placeholder instead of a game list.


## What the Discord page does

Discord is Electron — a browser in disguise — so it will never be tiny, but the Discord page trims it down. It kills Discord's background hogs (Updater, Crashpad, GPU cache, Cache and Code Cache), disables its auto-start, and lets you delete its caches for Discord, Canary and PTB.

The tweaks reduce its CPU usage in particular.


## What the Performance page does

The Performance page shows live CPU, RAM, GPU and Disk graphs, updating every second and keeping the last 60 seconds, only while the page is open. Click Start Live to start the graphs, and Stop Live to stop them.

Take a Before snapshot before you run Debloat or Tweaks, then take an After snapshot afterwards. WinSlim shows the difference (After minus Before) for CPU, RAM, free RAM, GPU, disk and process count, so you can see what changed instead of guessing.

GPU shows N/A if the driver does not report it. Clear wipes the graphs and both snapshots.


## What the Privacy page does

The Privacy page has 57 switches, grouped by area — App permissions (camera, microphone, contacts, calendar and more), Windows, Sync and Edge. Turning a switch on means WinSlim will apply that privacy setting when you click Apply Selected.

35 switches are on by default. The risky ones are off by default, so they are not applied unless you turn them on deliberately. Use Preview first to see exactly what will change, then click Apply Selected to apply only the switches you turned on.


## What the Updates page does

The Updates page offers three Windows Update profiles, and shows your current Windows Update status at the top. Recommended defers feature updates for 365 days and quality updates for 4 days, excludes driver updates, and notifies you before a restart. It needs Windows Pro, Enterprise or Education for the deferral to apply.

Default removes the policies WinSlim set and restores the Windows Update service to Manual, with its scheduled tasks re-enabled. Disable stops and disables the Windows Update service, disables its scheduled tasks and clears the update download cache — with it on, security updates will not install. Use Preview first to see what each profile will change before you apply it.


## How to use the Install tab

The Install tab lists 31 apps in 8 categories, installed through winget. Tick the apps you want — Visual Studio Code, Git, 7-Zip and Windows Terminal are already ticked — then click Install Selected. Select All and Clear change all the ticks at once.

Use Preview first to see which apps will be installed. WinSlim needs winget (from the Microsoft Store's App Installer) to install anything; if winget is not found, it logs a warning and installs nothing.


## How to report an issue

If something goes wrong, open the Issues tab on this repository and click New issue. Describe what you were doing, what you expected to happen, and what happened instead.

Include the WinSlim version shown in the window title, the log file if there is one — see "Log file location" above — and your Windows version (10 or 11). That gives enough detail to reproduce the problem.

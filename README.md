# WinSlim — Windows 10 / 11 Debloat & Tweaks Tool

A single-file PowerShell tool with a dark, modern window: a sidebar
(Home, Debloat, Tweaks, Install, Log) and toggle switches for everything.
Pick what you want, click Run, and it does it — with a log of everything.

## What it does

| Tab | What it does |
|---|---|
| **Debloat** | Removes preinstalled bloatware apps (3D Viewer, Skype, Groove Music, Maps, Weather, News, Candy Crush, Spotify, TikTok, Instagram, Facebook, Disney+, … — 29 apps listed, 23 pre-checked as safe). Xbox apps, Mail & Calendar and Clipchamp are listed but **off** by default. |
| **Tweaks** | 68 switches in groups — Performance & Visual (faster UI response, no animations, best-performance effects, no transparency), Power (high performance plan, fast startup off, HPET off), Gaming (Game Mode + GPU scheduling), Privacy (no Bing web search in Start, Widgets off, Copilot off, Recall off, typing data off, feedback off, shared experiences off, telemetry tasks off, plus Office/browser/Defender telemetry off, SmartScreen off, clipboard history off, biometrics off), Network (Wi-Fi Sense off, Teredo off, Cloudflare DNS), Updates (auto-updates off, drivers excluded, Store updates off, UTC time), Services (telemetry services, SysMain, Search indexing, Print Spooler, Fax, Xbox Live, Bluetooth, NVIDIA telemetry), Cleanup (temp files, Update cache, Recycle Bin, flush DNS) — plus the original 25 (telemetry, Start ads, background apps, ad ID, Activity History, Cortana, file extensions, location, OneDrive uninstall, hibernation, Game DVR, dark mode) and the 12 FPS tweaks from the verified Downloads.rar pack. 27 are on by default; the risky ones (auto-updates off, SmartScreen off, Print Spooler, Teredo) stay off until you pick them. |
| **Install** | Installs common apps with winget: VS Code, Git, 7-Zip, Windows Terminal (pre-checked), plus Chrome, Firefox, Python, VLC, Notepad++, Discord, Steam, PowerToys. |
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

## Safety

- Must run as Administrator — it tells you if you are not, and disables the Run buttons.
- **Create a restore point before you change anything** (button at the top).
- Every action checks first (an app that is already gone is skipped), so running WinSlim twice is safe.
- Nothing is downloaded except the apps you choose on the Install tab (via winget).
- Removed apps can be reinstalled from the Microsoft Store; a restore point undoes the rest.

## Verified so far

- PowerShell parser: 0 syntax errors (checked with PowerShell 7.4.6).
- Logic smoke-tested: 29 debloat apps / 68 tweaks / 12 install apps load correctly; dry-run paths for remove / tweak / install all log correctly; missing Appx commands are handled gracefully instead of crashing; every tweak Id has a matching handler (dispatch test).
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

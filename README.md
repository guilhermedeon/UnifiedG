# UnifiedG

A collection of custom, production-ready remotes for [Unified Remote](https://www.unifiedremote.com/), authored by `g`. Features streamlined controls for media playback (tuned to custom MPV.NET keybindings via `context/input.conf`) and Windows system power management.

---

## 📱 Remotes Included

### All-In-One Remote

| Remote | Description | Highlights |
| :--- | :--- | :--- |
| **`gAIO`** | Unified MPV & Windows sleep timer remote | Streamlined **Main** tab with daily essentials (Play/Pause, Prev/Next, -1m/-5s/+5s/+1m seek, Cycle Sub, Compressor toggle, and 1h / 1h30m / 2h / Cancel shutdown timers), global hardware volume key mapping, plus dedicated **MPV** and **Timer** tabs for occasional extras. |

### Media Remotes (MPV & MPV.NET)

| Remote | Description | Highlights |
| :--- | :--- | :--- |
| **`gMPV`** | Classic, lightweight MPV controller | Fast single-tab playback, playlist navigation, chapter stepping, volume up/down/mute, and seek intervals. |
| **`gMPV v2`** | Advanced multi-tab remote tuned for **MPV.NET** | 4-tab interface covering granular seeking (-5m to +5m), audio track cycling, subtitle delay & positioning, speed scaling (0.5x to 2.0x), aspect ratio cycling, frame stepping, and stream URL loading. |

### Power & Timer Remotes (Windows)

| Remote | Description | Highlights |
| :--- | :--- | :--- |
| **`gSleepTimer`** | Classic shutdown timer | Quick-access grid for scheduled shutdowns from 10 minutes to 4.5 hours with collision-free cancellation. |
| **`gSleepTimer v2`** | Smart power manager & live timer | Real-time countdown label (1-second tick), visual progress bar, instant increments (+5m, +15m, -5m), custom duration prompt dialog, and sleep / hibernate / workstation lock integration. |

---

## 🚀 Installation & Setup

### 1. Copy to Custom Remotes Directory

Copy the desired remote folders (`gAIO`, `gMPV`, `gMPV v2`, `gSleepTimer`, `gSleepTimer v2`) into your Unified Remote **Custom Remotes** folder:

- **Windows:** `%APPDATA%\Unified Remote\Remotes\Custom\`
- **macOS:** `~/Library/Application Support/Unified Remote/Remotes/Custom/`
- **Linux:** `~/opt/urserver/remotes/custom/`

#### PowerShell Example (Windows):
```powershell
# Copy all remotes into your Unified Remote Custom folder:
Copy-Item -Recurse -Path "gAIO", "gMPV", "gMPV v2", "gSleepTimer", "gSleepTimer v2" -Destination "$env:APPDATA\Unified Remote\Remotes\Custom\"
```

### 2. Reload Server Remotes

1. Open your browser and navigate to the Unified Remote Web Manager: [http://localhost:9510/web](http://localhost:9510/web).
2. Go to **Settings** > **Remotes**.
3. Click **Reload** to refresh the remote catalog.
4. Open the Unified Remote app on your mobile device to start using them.

---

## 🛠️ Remote Details & Features

### 🎛️ gAIO

Unified all-in-one remote combining daily-driver MPV controls and core Windows sleep timer presets on the primary tab, with hardware volume rocker mapping (`onVolumeUp` / `onVolumeDown`) active across all tabs:
- **Tab 1: Main**
  - Play/Pause toggle and Prev / Next playlist navigation.
  - Quick seek row: `-1 min`, `-5 sec`, `+5 sec`, `+1 min`.
  - One-tap `Cycle Sub` and `Compressor` (`F5` audio filter toggle) buttons.
  - Core Windows shutdown presets: `1h`, `1h30m`, `2h`, and a prominent red `Cancel` button (collision-free via `shutdown -a`).
- **Tab 2: MPV**
  - Stop, Fullscreen, Mute, chapter navigation (`Prev Chapter` / `Next Chapter`), Focus MPV window, custom shader toggle, Cycle Audio Track, Toggle Subtitles, and fine subtitle delay (`-0.1s` / `+0.1s`).
- **Tab 3: Timer**
  - Extra Windows shutdown presets (`15m`, `30m`, `45m`, `2h30m`, `3h`, `4h`), custom duration dialog (`1-1440 min`), and `Cancel` — all collision-free via `shutdown -a`.

### 🎵 gMPV

Classic, lightweight MPV and MPV.NET media remote:
- **Playback Controls:** Large Play/Pause toggle, Stop, and Fullscreen switch.
- **Navigation:** Next / Previous playlist file navigation and chapter stepping.
- **Audio & Seeking:** Master volume up / down / mute, and quick 5s / 1m (60s) directional seeking.
- **Hardware Volume Integration:** Native binding to mobile device volume rocker buttons via `onVolumeUp` and `onVolumeDown`.

### 🎬 gMPV v2

Built specifically for power users running MPV / MPV.NET:
- **Tab 1: Playback**
  - Large Play/Pause, Stop, and Fullscreen toggle.
  - Playlist item navigation (`Prev File` / `Next File`).
  - Chapter navigation.
  - Granular seek pad: `-5m`, `-30s`, `-5s`, `+5s`, `+30s`, `+5m`.
  - Master volume controls and mute toggle.
- **Tab 2: Audio and Subs**
  - Cycle audio tracks and adjust audio delay (`-0.1s` / `+0.1s`).
  - Cycle subtitle tracks and toggle subtitle visibility.
  - Fine subtitle delay sync (`-0.1s` / `+0.1s`).
  - Move subtitle position up/down on-screen.
- **Tab 3: Video and Speed**
  - Playback speed scaling: `0.5x`, `-10%`, `1.0x` (reset), `+10%`, `2.0x`.
  - Aspect ratio toggle and deinterlacing switch.
  - Screenshot capture and on-screen statistics (OSD).
- **Tab 4: Tools and OSD**
  - Window focus trigger for MPV.NET.
  - A-B loop and infinite file loop toggles.
  - Precise frame-stepping (backward and forward).
  - Open URL dialog: prompts for a stream URL and sends it directly to the player.

### 💤 gSleepTimer

Classic Windows shutdown timer:
- **Quick-Access Grid:** One-tap shutdown scheduling from 10 minutes to 4.5 hours (`10m`, `20m`, `30m`, `1h`, `1.5h`, `2h`, `2.5h`, `3h`, `3.5h`, `4h`, `4.5h`).
- **Collision Protection:** Automatically executes `shutdown -a` before initiating a new timer to prevent Windows Error 1190.
- **Dedicated Abort:** Prominent Cancel button to immediately abort any pending shutdown.

### ⏱️ gSleepTimer v2

Modernized Windows power management remote:
- **Live Countdown & Progress Bar:** Updates every second with formatted remaining time (`Shutting down in 1h 15m 00s`) and visual progress percentage.
- **Quick Timer Presets:** `15m`, `30m`, `45m`, `1h`, `2h`, `3h`.
- **Delta Adjustments:** Add or subtract time on-the-fly (`-5m`, `+5m`, `+15m`) with safe minimum boundary clamps.
- **Custom Duration Input:** Dialog prompt allowing exact duration input in minutes (1 to 1440 minutes).
- **Extended Power Modes:** Immediate Sleep, Hibernate, System Restart, and Workstation Lock via native Windows APIs with automatic command-line fallbacks.
- **Collision Protection:** Automatically runs `shutdown -a` before scheduling new timeouts to prevent Windows Error 1190 (*"A system shutdown has already been scheduled"*).

---

## 📋 Technical Specifications & Compatibility

- **Author:** `g`
- **Server Compatibility:** Unified Remote Server v3.x on Windows.
- **Client Compatibility:** Unified Remote for Android and iOS.
- **Platform Architecture:**
  - Layouts defined with standard XML matching Unified Remote layout specifications.
  - Backend scripts written in Lua 5.1 / LuaJIT with defensive error handling (`pcall`).
  - Native Windows power features use LuaJIT FFI with CLI fallbacks (`rundll32.exe`, `shutdown.exe`).
- **Styling Standards:** Compliant with official named colors (`red`, `grey`, `blue`, etc.) and hex background support (`lightcolor` / `darkcolor`).

---

## 🤝 Contributing & Development Rules

Contributions must follow the project rules outlined in [`AGENTS.md`](./AGENTS.md):
- **Mandatory Feature Branching:** Always create a dedicated branch (`feat/<name>`, `fix/<name>`, `docs/<name>`, `refactor/<name>`). Never commit directly to `main` or `master`.
- **Zero-Test Constraint:** Do not create test files or execute test suites; use static syntax validation only.
- **Static Syntax Validation:** Verify Lua scripts via LuaJIT compiler (`loadfile`) and XML files via XML DOM parsers.
- **Lua Execution Safety:** Never execute or invoke Lua action functions directly on development machines. These handlers dispatch real OS commands (shutdown, reboot, sleep, lock, volume changes). Testing them at runtime will power off, lock, or alter the host computer.
- **Git Discipline:** Use Conventional Commits (`feat:`, `fix:`, `refactor:`, `docs:`, `chore:`).

---

## 📄 License

Distributed under the MIT License (or as designated by the repository owner).

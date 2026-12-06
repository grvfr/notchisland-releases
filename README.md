# NotchIsland

A Dynamic Island for the MacBook notch. Hover over the notch and it opens into:

- **Home** with widgets you can add, move and resize: clock, calendar, timer, battery, system stats
- **Spotify** controls with album art, progress, and synced lyrics
- **Claude** usage: tokens today and this week, plan limits, and whether Claude Code is working
- **Discord** mute/deafen/camera/screen-share controls with a LIVE indicator and global shortcuts
- **Clips**: a replay buffer that saves the last 5 or 15 seconds of your screen
- **Record** voice memos or your screen, a **Dropbox** shelf for files, and animation speed controls

Requires a Mac with a notch running macOS 15 or later.

## Install

Paste this into Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/grvfr/notchisland-releases/main/install.sh | bash
```

It downloads the latest version, puts it in Applications and opens it. Or install by hand:

1. Download **NotchIsland.zip** from the [latest release](../../releases/latest).
2. Unzip it and drag **NotchIsland.app** into your **Applications** folder.
3. The first time, **right-click the app → Open → Open**. (It isn't notarized by Apple, so macOS asks once.)
   If macOS still blocks it, go to System Settings → Privacy & Security and click **Open Anyway**.

Some features ask for permission the first time you use them: Accessibility (Discord controls and shortcuts),
Screen Recording (screen recording and Clips), Microphone (voice memos) and Automation (Spotify).

## Updates

NotchIsland checks this page for new versions every few hours and installs them by itself while the island is
closed, then restarts. Every update is signed, and the app refuses anything that isn't. You can turn automatic
installs off in Settings → About.

Because the app isn't signed with an Apple Developer ID, macOS may ask you to grant Accessibility or Screen
Recording again after an update.

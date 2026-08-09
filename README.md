<p align="center">
  <img src="assets/appicon.png" width="128" alt="WhisperBar icon">
</p>

<h1 align="center">WhisperBar</h1>

<p align="center"><b>Speak. It types.</b><br>
Local dictation for your Mac — double-tap <kbd>⌥</kbd> anywhere and your words land at the cursor.<br>
Private, on-device, instant.</p>

<p align="center">
  <a href="https://4xiomdev.github.io/whisperbar/">Website</a> ·
  <a href="https://github.com/4xiomdev/whisperbar/releases/latest/download/WhisperBar.dmg">Download DMG</a> ·
  <a href="https://github.com/sponsors/4xiomdev">Sponsor</a>
  <br><br>
  <img src="https://img.shields.io/github/downloads/4xiomdev/whisperbar/total?style=flat-square&color=3873ff&label=downloads" alt="downloads">
  <img src="https://img.shields.io/badge/macOS-15%2B-white?style=flat-square" alt="macOS 15+">
  <img src="https://img.shields.io/badge/Apple%20silicon-native-white?style=flat-square" alt="Apple silicon">
</p>

## Install

One line — downloads the latest release, installs to Applications, clears quarantine, launches:

```sh
curl -fsSL https://4xiomdev.github.io/whisperbar/install.sh | sh
```

Or grab the [DMG](https://github.com/4xiomdev/whisperbar/releases/latest/download/WhisperBar.dmg) and drag to Applications (first launch: right-click → Open — indie build, not yet notarized).

Guided setup runs on first launch: microphone → accessibility (drag-and-drop, with live detection) → a try-it dictation box. WhisperBar detects your Mac and picks the right Whisper model; it downloads once, then everything runs offline.

## What you get

- **Dictation at your cursor** — a small glass capsule follows the caret; stop, and the transcript is pasted right where you were typing. `⌥⌥` to start and stop, in any app.
- **On-device, full stop** — [MLX Whisper](https://github.com/ml-explore/mlx-examples) on Apple silicon. No cloud, no account, no telemetry. Audio is deleted after transcription.
- **Warm engine** — the model stays resident between dictations, so it feels instant.
- **Clipboard history** *(optional)* — `⌥⌘V` opens a searchable palette of everything you've copied, including screenshots. Stored only on your Mac.
- **Six models, four languages** — Tiny to Large v3, English/Spanish/Arabic/auto.

## Support

WhisperBar is free. If it earns a spot in your day:
[GitHub Sponsors](https://github.com/sponsors/4xiomdev) · [Buy Me a Coffee](https://buymeacoffee.com/4xiom)

Made by [@4xiom_](https://x.com/4xiom_).

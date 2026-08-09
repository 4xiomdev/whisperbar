#!/bin/sh
# WhisperBar installer — https://4xiomdev.github.io/whisperbar/
#   curl -fsSL https://4xiomdev.github.io/whisperbar/install.sh | sh
#
# Downloads the latest release DMG, installs to /Applications, clears the
# quarantine flag (the build is an indie ad-hoc signature, not notarized —
# this replaces the right-click → Open dance), and launches WhisperBar.
# On first run the app detects your Mac, recommends the right Whisper
# model, and downloads it automatically; after that everything is offline.
set -eu

DMG_URL="https://github.com/4xiomdev/whisperbar/releases/latest/download/WhisperBar.dmg"
TMP_DIR="$(mktemp -d /tmp/whisperbar-install.XXXXXX)"
trap 'rm -rf "$TMP_DIR"' EXIT

say() { printf '\033[1m✦ %s\033[0m\n' "$1"; }

# Sanity: Apple silicon + macOS 15+.
if [ "$(uname -m)" != "arm64" ]; then
  echo "WhisperBar needs Apple silicon (M-series). This Mac is $(uname -m)." >&2
  exit 1
fi
MAJOR="$(sw_vers -productVersion | cut -d. -f1)"
if [ "$MAJOR" -lt 15 ]; then
  echo "WhisperBar needs macOS 15 or newer (found $(sw_vers -productVersion))." >&2
  exit 1
fi

say "Downloading WhisperBar…"
curl -fSL --progress-bar "$DMG_URL" -o "$TMP_DIR/WhisperBar.dmg"

say "Installing…"
MOUNT="$TMP_DIR/mount"
mkdir -p "$MOUNT"
hdiutil attach "$TMP_DIR/WhisperBar.dmg" -mountpoint "$MOUNT" -nobrowse -quiet

DEST="/Applications"
[ -w "$DEST" ] || DEST="$HOME/Applications"
mkdir -p "$DEST"
rm -rf "$DEST/WhisperBar.app"
cp -R "$MOUNT/WhisperBar.app" "$DEST/WhisperBar.app"
hdiutil detach "$MOUNT" -quiet

# Clear quarantine so Gatekeeper doesn't demand the right-click ritual.
xattr -dr com.apple.quarantine "$DEST/WhisperBar.app" 2>/dev/null || true

say "Launching…"
open "$DEST/WhisperBar.app"

say "Done — WhisperBar lives in your menu bar."
echo "  Setup opens on first launch: it walks mic + accessibility, then"
echo "  picks the right Whisper model for this Mac (downloads once,"
echo "  runs offline forever). Double-tap ⌥ anywhere to dictate."

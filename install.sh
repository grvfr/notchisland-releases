#!/bin/bash
# NotchIsland installer: downloads the latest release and puts it in Applications.
#   curl -fsSL https://raw.githubusercontent.com/grvfr/notchisland-releases/main/install.sh | bash
set -euo pipefail

REPO="grvfr/notchisland-releases"
APP="NotchIsland.app"

bold() { printf "\033[1m%s\033[0m\n" "$1"; }
fail() { printf "\033[31mError: %s\033[0m\n" "$1" >&2; exit 1; }

[ "$(uname)" = "Darwin" ] || fail "NotchIsland only runs on macOS."
MAJOR=$(sw_vers -productVersion | cut -d. -f1)
[ "$MAJOR" -ge 15 ] || fail "NotchIsland needs macOS 15 or later (you have $(sw_vers -productVersion))."

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

bold "Finding the latest NotchIsland..."
curl -fsSL "https://github.com/$REPO/releases/latest/download/latest.json" -o "$TMP/latest.json" \
  || fail "Couldn't reach GitHub."
VERSION=$(plutil -extract version raw -o - "$TMP/latest.json")
URL=$(plutil -extract url raw -o - "$TMP/latest.json")
SHA=$(plutil -extract sha256 raw -o - "$TMP/latest.json" 2>/dev/null || true)

bold "Downloading NotchIsland ${VERSION}..."
curl -fL --progress-bar "$URL" -o "$TMP/NotchIsland.zip" || fail "Download failed."
if [ -n "$SHA" ]; then
  echo "$SHA  $TMP/NotchIsland.zip" | shasum -a 256 -c - >/dev/null 2>&1 || fail "Download was corrupted (checksum mismatch)."
fi
ditto -x -k "$TMP/NotchIsland.zip" "$TMP" || fail "Couldn't unpack the download."
[ -d "$TMP/$APP" ] || fail "The download didn't contain $APP."

DEST="/Applications"
[ -w "$DEST" ] || DEST="$HOME/Applications"
mkdir -p "$DEST"

bold "Installing to ${DEST}..."
pkill -x NotchIsland 2>/dev/null && sleep 1 || true
rm -rf "$DEST/$APP"
ditto "$TMP/$APP" "$DEST/$APP"
xattr -dr com.apple.quarantine "$DEST/$APP" 2>/dev/null || true

open "$DEST/$APP"
printf "\n\033[32mOK: NotchIsland %s is installed and running.\033[0m\n" "$VERSION"
echo "  Hover over your notch to open it. It updates itself from now on."
echo "  Some features ask for permission the first time (Accessibility, Screen Recording, Microphone)."

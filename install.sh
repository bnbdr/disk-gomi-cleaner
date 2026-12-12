#!/bin/bash
# Installs the newest Disk Gomi Cleaner release into /Applications (or ~/Applications).
#   curl -fsSL https://raw.githubusercontent.com/bnbdr/disk-gomi-cleaner/main/install.sh | bash
# A specific version: ... | VERSION=0.1.0 bash
set -euo pipefail

REPO="bnbdr/disk-gomi-cleaner"
APP="Disk Gomi Cleaner.app"

fail() { echo "Error: $*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || fail "Disk Gomi Cleaner runs on macOS only."
major=$(sw_vers -productVersion | cut -d. -f1)
[ "$major" -ge 14 ] || fail "Disk Gomi Cleaner needs macOS 14 or later (this Mac has $(sw_vers -productVersion))."

if [ -n "${VERSION:-}" ]; then
  VERSION="${VERSION#v}"
  url="https://github.com/$REPO/releases/download/v$VERSION/Disk-Gomi-Cleaner-$VERSION.zip"
else
  # newest release first; includes prereleases (unsigned builds)
  url=$(curl -fsSL "https://api.github.com/repos/$REPO/releases?per_page=10" \
    | grep -o '"browser_download_url": *"[^"]*/Disk-Gomi-Cleaner-[^"]*\.zip"' \
    | head -n 1 | sed 's/.*"\(https[^"]*\)"$/\1/') || true
  [ -n "$url" ] || fail "no release found at https://github.com/$REPO/releases"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

echo "Downloading $(basename "$url")…"
curl -fL --progress-bar -o "$tmp/app.zip" "$url" || fail "download failed: $url"
ditto -x -k "$tmp/app.zip" "$tmp" || fail "couldn't unzip the download"
[ -d "$tmp/$APP" ] || fail "the download doesn't contain $APP"

dest="/Applications"
[ -w "$dest" ] || { dest="$HOME/Applications"; mkdir -p "$dest"; }

# quit a running copy before replacing it
osascript -e 'tell application id "io.github.bnbdr.diskgomicleaner" to quit' >/dev/null 2>&1 || true

rm -rf "$dest/$APP"
ditto "$tmp/$APP" "$dest/$APP"
xattr -dr com.apple.quarantine "$dest/$APP" 2>/dev/null || true

echo "Installed $dest/$APP"
open "$dest/$APP"

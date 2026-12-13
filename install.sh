#!/bin/bash
# Installs the newest Gomi Disk Cleaner build (the release tagged "latest") into /Applications (or ~/Applications).
#   curl -fsSL https://raw.githubusercontent.com/bnbdr/gomi-disk-cleaner/main/install.sh | bash
# A specific version: ... | bash -s 0.1.0   (or ... | VERSION=0.1.0 bash)
set -euo pipefail

REPO="bnbdr/gomi-disk-cleaner"

fail() { echo "Error: $*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || fail "Gomi Disk Cleaner runs on macOS only."
major=$(sw_vers -productVersion | cut -d. -f1)
[ "$major" -ge 14 ] || fail "Gomi Disk Cleaner needs macOS 14 or later (this Mac has $(sw_vers -productVersion))."

VERSION="${1:-${VERSION:-latest}}"
VERSION="${VERSION#v}"
tag=$([ "$VERSION" = "latest" ] && echo latest || echo "v$VERSION")

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# releases made before the app was renamed have the old file and app names
got=""
for names in "Gomi-Disk-Cleaner|Gomi Disk Cleaner.app" "Disk-Gomi-Cleaner|Disk Gomi Cleaner.app"; do
  file="${names%%|*}"; APP="${names#*|}"
  zip="$file.zip"; [ "$VERSION" = "latest" ] || zip="$file-$VERSION.zip"
  url="https://github.com/$REPO/releases/download/$tag/$zip"
  if curl -fsIL -o /dev/null "$url"; then got="$url"; break; fi
done
[ -n "$got" ] || fail "no download found for $tag at https://github.com/$REPO/releases"

echo "Downloading $(basename "$got")…"
curl -fL --progress-bar -o "$tmp/app.zip" "$got" || fail "download failed: $got"
ditto -x -k "$tmp/app.zip" "$tmp" || fail "couldn't unzip the download"
[ -d "$tmp/$APP" ] || fail "the download doesn't contain $APP"

dest="/Applications"
[ -w "$dest" ] || { dest="$HOME/Applications"; mkdir -p "$dest"; }

# quit a running copy before replacing it
for id in io.github.bnbdr.gomidiskcleaner io.github.bnbdr.diskgomicleaner; do
  osascript -e "tell application id \"$id\" to quit" >/dev/null 2>&1 || true
done

rm -rf "$dest/$APP"
# the app's old name, from before the rename
[ "$APP" = "Disk Gomi Cleaner.app" ] || rm -rf "$dest/Disk Gomi Cleaner.app"
ditto "$tmp/$APP" "$dest/$APP"
xattr -dr com.apple.quarantine "$dest/$APP" 2>/dev/null || true

echo "Installed $dest/$APP"
open "$dest/$APP"

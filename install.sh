#!/bin/sh
# Install Probhat from this repo into /Library/Keyboard Layouts.
set -eu

DEST="/Library/Keyboard Layouts"
SRC=$(cd "$(dirname "$0")" && pwd -P)

[ "$(uname -s)" = "Darwin" ] || { echo "Error: macOS only" >&2; exit 1; }

for f in Probhat.keylayout Probhat.icns; do
    [ -s "$SRC/$f" ] || { echo "Error: $SRC/$f not found" >&2; exit 1; }
    echo "Installing $f -> $DEST"
    sudo install -m 0644 -o root -g wheel "$SRC/$f" "$DEST/$f"
    cmp -s "$SRC/$f" "$DEST/$f" || { echo "Error: verification failed for $f" >&2; exit 1; }
done

echo "Done. Log out and back in (or reboot) to apply changes."

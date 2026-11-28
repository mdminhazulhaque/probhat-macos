#!/bin/sh
# Remove Probhat from /Library/Keyboard Layouts.
set -eu

DEST="/Library/Keyboard Layouts"

for f in Probhat.keylayout Probhat.icns; do
    if [ -e "$DEST/$f" ]; then
        echo "Removing $DEST/$f"
        sudo rm -f -- "$DEST/$f"
    fi
done

echo "Done. Log out and back in (or reboot) to apply changes."

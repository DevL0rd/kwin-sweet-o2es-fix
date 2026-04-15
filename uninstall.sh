#!/bin/sh
set -eu

TARGET_FILE="$HOME/.config/plasma-workspace/env/kwin-compose-o2es-workaround.sh"

if [ -f "$TARGET_FILE" ]; then
    rm -f "$TARGET_FILE"
    echo "Removed: $TARGET_FILE"
else
    echo "Nothing to remove: $TARGET_FILE"
fi

echo "Log out and back in to remove the workaround from your session."

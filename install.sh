#!/bin/sh
set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
TARGET_DIR="$HOME/.config/plasma-workspace/env"
TARGET_FILE="$TARGET_DIR/kwin-compose-o2es-workaround.sh"
SOURCE_FILE="$REPO_DIR/kwin-compose-o2es-workaround.sh"

mkdir -p "$TARGET_DIR"

if [ -f "$TARGET_FILE" ]; then
    cp "$TARGET_FILE" "$TARGET_FILE.bak"
fi

install -m 0755 "$SOURCE_FILE" "$TARGET_FILE"

echo "Installed: $TARGET_FILE"
echo "Log out and back in for the workaround to take effect."

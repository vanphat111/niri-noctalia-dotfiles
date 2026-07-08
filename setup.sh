#!/bin/bash

REPO_DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
TARGET_DIR="$HOME/.config"

SERVICES=("niri" "noctalia")

mkdir -p "$TARGET_DIR"

for SERVICE in "${SERVICES[@]}"; do
  SRC="$REPO_DIR/$SERVICE"
  DEST="$TARGET_DIR/$SERVICE"

  if [ -L "$DEST" ] && [ "$(readlink "$DEST")" = "$SRC" ]; then
    echo "$SERVICE is already correctly symlinked. Skipping."
    continue
  fi

  if [ -e "$DEST" ] || [ -L "$DEST" ]; then
    BACKUP="$DEST.bak_$(date +%Y%m%d_%H%M%S)"
    echo "Existing configuration for $SERVICE detected at $DEST"
    echo "Backing up old configuration to $BACKUP"
    mv "$DEST" "$BACKUP"
  fi

  echo "Creating symlink for $SERVICE..."
  ln -s "$SRC" "$DEST"
  echo "Successfully linked $SERVICE!"
done

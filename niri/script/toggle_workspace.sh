#!/bin/bash
TARGET_WORKSPACE=$1
STATE_FILE="/tmp/niri_last_workspace"

# Lấy ID của workspace đang focus hiện tại
CURRENT_WORKSPACE=$(niri msg -j workspaces | jq '.[] | select(.is_focused == true) | .idx')

# Nếu đang ở đúng workspace mục tiêu, nhảy về workspace trước đó
if [ "$CURRENT_WORKSPACE" = "$TARGET_WORKSPACE" ]; then
  if [ -f "$STATE_FILE" ]; then
    LAST_WORKSPACE=$(cat "$STATE_FILE")
    echo "$CURRENT_WORKSPACE" >"$STATE_FILE"
    niri msg action focus-workspace "$LAST_WORKSPACE"
  fi
else
  # Lưu lại workspace hiện tại trước khi nhảy sang workspace mới
  echo "$CURRENT_WORKSPACE" >"$STATE_FILE"
  niri msg action focus-workspace "$TARGET_WORKSPACE"
fi

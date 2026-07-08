#!/bin/bash
PORT="HDMI-A-1"

if pgrep -x "wl-mirror" >/dev/null; then
  pkill -x "wl-mirror"
  notify-send "wl-mirror" "Screen mirroring disabled."
  exit 0
fi

CURRENT_WIN=$(niri msg --json focused-window | jq -r '.id // empty')

if niri msg outputs | grep -q "$PORT"; then
  wl-mirror -F $(niri msg --json focused-output | jq -r .name) &
else
  notify-send "wl-mirror" "Warning: No extended screen found on port $PORT."
  wl-mirror $(niri msg --json focused-output | jq -r .name) &
fi

sleep 0.25

MIRROR_WIN=$(niri msg --json windows | jq -r '.[] | select(.app_id == "at.yrlf.wl_mirror") | .id' | tail -n 1)

if [ -n "$MIRROR_WIN" ] && [ -n "$CURRENT_WIN" ]; then
  niri msg action focus-window --id "$MIRROR_WIN"
  niri msg action focus-window --id "$CURRENT_WIN"
fi

#!/bin/sh
set -e

mkdir -p "$HOME/.config/obsidian" "$HOME/.cache"

Xvfb :99 -screen 0 1280x800x24 -nolisten tcp >/tmp/xvfb.log 2>&1 &
export DISPLAY=:99

for i in $(seq 1 50); do
  [ -S /tmp/.X11-unix/X99 ] && break
  sleep 0.2
done

exec /usr/bin/obsidian --no-sandbox --disable-gpu --disable-dev-shm-usage --disable-software-rasterizer

#!/bin/bash


CONFIG_DIR="$HOME/.config/waybar"
CURRENT="$CONFIG_DIR/config.jsonc"
TOP="$CONFIG_DIR/config-top.jsonc"
BOTTOM="$CONFIG_DIR/config-bottom.jsonc"

if cmp -s "$CURRENT" "$TOP"; then
    cp "$BOTTOM" "$CURRENT"
else
    cp "$TOP" "$CURRENT"
fi

killall waybar
hyprctl dispatch exec waybar

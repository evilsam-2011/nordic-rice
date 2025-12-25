#!/bin/bash

# --- 1. Hyprland Border Colors ---
ACTIVE_BORDER="rgba(88b5faff) rgba(ffffffff) 45deg"
INACTIVE_BORDER="rgba(4C6A80aa)"
hyprctl keyword general:col.active_border "$ACTIVE_BORDER"
hyprctl keyword general:col.inactive_border "$INACTIVE_BORDER"

# --- 2. Clean Theme Switch for Nautilus ---
pkill nautilus

# --- 3. Wallpaper & Waybar ---
swww img ~/rice/sapphire/wallpaper/space.png --transition-type center
pkill waybar
waybar -c ~/rice/sapphire/waybar/config.jsonc -s ~/rice/sapphire/waybar/style.css

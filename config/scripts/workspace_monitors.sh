#!/bin/bash

workspace=$1
monitor1="eDP-1"
monitor2="HDMI-A-1"

# workspace 1 -> monitor1 = 1, monitor2 = 11
monitor1_ws=$workspace
monitor2_ws=$((workspace + 10))

# Hyprland 0.57+: dispatch recebe expressões Lua (hl.dsp.*)
hyprctl dispatch "hl.dsp.focus({ workspace = $monitor1_ws })"
hyprctl dispatch "hl.dsp.focus({ workspace = $monitor2_ws })"
hyprctl dispatch "hl.dsp.workspace.move({ workspace = $monitor2_ws, monitor = \"$monitor2\" })"
hyprctl dispatch "hl.dsp.workspace.move({ workspace = $monitor1_ws, monitor = \"$monitor1\" })"

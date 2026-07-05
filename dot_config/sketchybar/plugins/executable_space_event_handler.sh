#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/plugins/update_icons.sh"

CURRENT_WORKSPACE="$1"

# Ensure we know which workspace is focused
if [ -z "$FOCUSED_WORKSPACE" ]; then
  FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)
fi

if [ $CURRENT_WORKSPACE = "$FOCUSED_WORKSPACE" ]; then
  sketchybar --set $NAME \
                 icon.highlight=on \
                 label.highlight=on \
                 background.border_color="$YELLOW" \
                 background.color="$BG_ACTIVE" \
                 background.border_width=2 \
             --set "space.${CURRENT_WORKSPACE}.bracket" \
                 background.border_color="$YELLOW"
else
  sketchybar --set $NAME \
                 icon.highlight=off \
                 label.highlight=off \
                 background.border_color="$GREY" \
                 background.color="$BG_INACTIVE" \
                 background.border_width=1 \
             --set "space.${CURRENT_WORKSPACE}.bracket" \
                 background.border_color="$TRANSPARENT"
fi

update_icons "$CURRENT_WORKSPACE"

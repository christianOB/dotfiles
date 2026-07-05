#!/bin/bash

# 1. Source files for colors
source "$CONFIG_DIR/colors.sh"

source "$CONFIG_DIR/plugins/update_icons.sh"

sketchybar --add event aerospace_workspace_change

monitors=$(aerospace list-monitors | awk -F ' | ' '{print $1}' | sort -n -r)

for monitor_id in $monitors; do
  workspaces=$(aerospace list-workspaces --monitor "$monitor_id" | sort -n)
  
  for workspace_id in $workspaces; do
    # Add Space Item
    sketchybar --add space "space.$workspace_id" left \
               --set "space.$workspace_id" \
                     space="$monitor_id" \
                     icon.string="$workspace_id" \
                     icon.color="$WHITE" \
                     icon.highlight_color="$YELLOW" \
                     label.color="$GREY" \
                     label.highlight_color="$WHITE" \
                     label.font="UbuntuSans Nerd Font:Regular:16.0" \
                     label.padding_right=12 \
                     background.color="$BG_INACTIVE" \
                     background.border_width=1 \
                     background.border_color="$GREY" \
                     background.height=26 \
                     background.corner_radius=6 \
                     script="$CONFIG_DIR/plugins/space_event_handler.sh $workspace_id" \
                     click_script="aerospace workspace $workspace_id" \
               --subscribe "space.$workspace_id" aerospace_workspace_change \
               --subscribe "space.$workspace_id" space_windows_change

    # Add Bracket
    sketchybar --add bracket "space.$workspace_id.bracket" "space.$workspace_id" \
               --set "space.$workspace_id.bracket" background.border_width=2

    # Add Padding
    sketchybar --add space "space.padding.$workspace_id" left \
               --set "space.padding.$workspace_id" width=10

    update_icons "$workspace_id"
  done
done

sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)

#!/usr/bin/env bash

source "$CONFIG_DIR/icons.sh"

update_icons() {
  local workspace_id="$1"
  # Fetch window list, extract app name (column 2), and trim whitespace
  local windows=$(aerospace list-windows --workspace "$workspace_id" | awk -F '|' '{print $2}' | sed 's/^[ \t]*//;s/[ \t]*$//')

  local icon_line=""
  if [ -z "$windows" ]; then
    icon_line=" —"
  else
    local unique_apps=$(echo "$windows" | sort -u)
    while read -r app; do
      [ -z "$app" ] && continue
      local icon=$(get_app_icon "$app")
      icon_line+="$icon  " # Spacing between icons
    done <<< "$unique_apps"
  fi

  sketchybar --animate tanh 10 --set "space.$workspace_id" label="$icon_line"
}

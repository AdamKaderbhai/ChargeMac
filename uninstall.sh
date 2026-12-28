#!/bin/bash
PLIST="$HOME/Library/LaunchAgents/com.user.battery-alert.plist"
launchctl bootout gui/$(id -u) "$PLIST" 2>/dev/null
rm -f "$PLIST" "$HOME/Library/Scripts/battery-alert.sh" "$HOME/.battery-low-alerted"
echo "Uninstalled."

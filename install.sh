#!/bin/bash
# Installs the battery alert and runs it every 60 seconds in the background.
set -e
DIR="$HOME/Library/Scripts"
PLIST="$HOME/Library/LaunchAgents/com.user.battery-alert.plist"
mkdir -p "$DIR" "$HOME/Library/LaunchAgents"
cp "$(dirname "$0")/battery-alert.sh" "$DIR/battery-alert.sh"
chmod +x "$DIR/battery-alert.sh"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>com.user.battery-alert</string>
  <key>ProgramArguments</key><array><string>$DIR/battery-alert.sh</string></array>
  <key>StartInterval</key><integer>60</integer>
  <key>RunAtLoad</key><true/>
</dict>
</plist>
PL
launchctl bootout gui/$(id -u) "$PLIST" 2>/dev/null || true
launchctl bootstrap gui/$(id -u) "$PLIST"
echo "Installed. Checking battery every 60 seconds."

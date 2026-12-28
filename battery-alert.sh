#!/bin/bash
# Says "Battery low" once when the battery drops to 20% or below while unplugged.
THRESHOLD=20
FLAG="$HOME/.battery-low-alerted"

info=$(pmset -g batt)
pct=$(echo "$info" | grep -Eo '[0-9]+%' | head -1 | tr -d '%')
[ -z "$pct" ] && exit 0   # no battery found

if echo "$info" | grep -q "Battery Power" && [ "$pct" -le "$THRESHOLD" ]; then
  if [ ! -f "$FLAG" ]; then
    # Always speak at 40% volume, then restore the previous volume and mute state
    vol=$(osascript -e 'output volume of (get volume settings)')
    muted=$(osascript -e 'output muted of (get volume settings)')
    osascript -e 'set volume output volume 40 without output muted'
    say "Battery low"
    if [[ "$vol" =~ ^[0-9]+$ ]]; then
      osascript -e "set volume output volume $vol"
    fi
    [ "$muted" = "true" ] && osascript -e 'set volume with output muted'
    touch "$FLAG"
  fi
else
  rm -f "$FLAG"   # plugged in or above threshold: re-arm for next time
fi

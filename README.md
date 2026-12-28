# ChargeMac

A small macOS utility that says "Battery low" out loud when your Mac's battery drops to 20% or lower while unplugged. It is plain bash with no dependencies.

## Install

```bash
git clone https://github.com/AdamKaderbhai/ChargeMac.git
cd ChargeMac
bash install.sh
```

This copies the script to `~/Library/Scripts` and sets up a LaunchAgent that checks the battery every 60 seconds, including after you restart and log in.

## How it behaves

- Speaks once each time the battery runs low, then stays quiet until you plug in or the charge goes back above 20%.
- Always speaks at 40% volume, even if your Mac is muted, then restores your previous volume and mute setting.
- Plays through the current sound output, including AirPods and other Bluetooth devices.

## Change the alert level

Edit `THRESHOLD=20` in `battery-alert.sh`, then run `bash install.sh` again.

## Test it

After installing, run this to hear the alert without waiting for a low battery:

```bash
sed -e 's/THRESHOLD=20/THRESHOLD=100/' -e 's/grep -q "Battery Power"/true/' ~/Library/Scripts/battery-alert.sh | HOME=$(mktemp -d) bash
```

If you changed the alert level, replace `THRESHOLD=20` in the command with your value.

## Uninstall

```bash
bash uninstall.sh
```

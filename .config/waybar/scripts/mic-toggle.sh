#!/usr/bin/env bash
# Toggle mute on all mics (state follows the default source), with a notification.

if pactl get-source-mute @DEFAULT_SOURCE@ | grep -q yes; then m=0; else m=1; fi

for s in $(pactl list short sources | cut -f2 | grep -v monitor); do
	pactl set-source-mute "$s" "$m"
done

if [ "$m" = 1 ]; then
	notify-send -t 1500 'Mics muted'
else
	notify-send -t 1500 'Mics live'
fi

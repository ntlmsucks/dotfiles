#!/bin/bash

STATE="/tmp/media-key-clicks"
DELAY=0.4

if [ -f "$STATE" ]; then
    COUNT=$(cat "$STATE")
else
    COUNT=0
fi

COUNT=$((COUNT + 1))
echo "$COUNT" > "$STATE"

(
    sleep "$DELAY"

    if [ -f "$STATE" ] && [ "$(cat "$STATE")" = "$COUNT" ]; then
        case "$COUNT" in
            1) playerctl play-pause ;;
            2) playerctl next ;;
            3) playerctl previous ;;
            *) playerctl play-pause ;;
        esac

        rm -f "$STATE"
    fi
) &


#!/bin/bash
# Turns the meeting light on/off when OverSight reports microphone activity.
device="" event=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    -device) device="$2"; shift ;;
    -event)  event="$2";  shift ;;
  esac
  shift
done

[[ "$device" == "microphone" ]] || exit 0
case "$event" in
  on)  shortcuts run "Busy Light" ;;
  off) shortcuts run "Free Light" ;;
esac

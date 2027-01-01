#!/bin/bash
# Installs the scripts and the launchd job for the current user.
set -euo pipefail

LABEL="local.format-fathom-notes"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS_DIR="$HOME/Scripts"
AGENTS_DIR="$HOME/Library/LaunchAgents"

mkdir -p "$SCRIPTS_DIR" "$AGENTS_DIR" "$HOME/Library/Logs"

# The files contain absolute paths, so point them at this user's home folder.
sed "s|/Users/ckasten|$HOME|g" "$SOURCE_DIR/format-fathom-notes.applescript" > "$SCRIPTS_DIR/format-fathom-notes.applescript"
sed "s|/Users/ckasten|$HOME|g" "$SOURCE_DIR/$LABEL.plist" > "$AGENTS_DIR/$LABEL.plist"
cp "$SOURCE_DIR/format_fathom_notes.py" "$SCRIPTS_DIR/"

# Reload the job if it is already running.
if launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null; then sleep 2; fi
launchctl bootstrap "gui/$(id -u)" "$AGENTS_DIR/$LABEL.plist"

echo "Installed. Watch it run: tail -f ~/Library/Logs/fathomwatcher.log"

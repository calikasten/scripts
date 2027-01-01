# Format Fathom Meeting Notes
Watches Dropbox for raw Fathom meeting summaries dropped by Zapier, reformats them into clean markdown, and saves the result to the desired directory. Last Updated 12/31/2026.

## What It Does

Fathom exports meeting summaries as raw text full of markdown timestamp links, inline bold prefixes, and inconsistent header levels. This pipeline turns each Fathom note into a clean markdown file saved within an Obsidian vault directory.

## How It Works

| Source | Action | Description |
|---|---|---|
| Fathom | Trigger | Meeting ends |
| Zapier | Event | Gets AI summary notes from most recent Fathom meeting |
| Zapier | Event | Creates a new .txt file with AI summary notes in file body and title as `YYYY-MM-DD {Meeting Name}` |
| Zapier | Event | New file saved to Fathom Meeting Notes folder in Dropbox
| Dropbox | Event | Files synced to folder in local file system |
| launchd | Event | Polls the Fathom Meeting Notes folder every 30 seconds watching for new files |
| launchd | Trigger | Finds newly uploaded .txt file of meeting notes and calls the AppleScript with the file path |
| AppleScript | Event | Script runs; builds destination output path and calls Python script for proper formatting
| Python | Event | Formats meeting notes and saves formatted file to destination output |
| launchd | Event | Moves original .txt file to `processed` folder so that notes aren't re-processed accidentally |

## Files

| File | Purpose |
|---|---|
| `local.format-fathom-notes.plist` | launchd job that checks for new notes every 30 seconds |
| `format-fathom-notes.applescript` | Builds the output path and calls the Python script |
| `format_fathom_notes.py` | Formats the notes |
| `install.sh` | Copies the files into place and starts the job |

## Installation

1. Clone the repo and open this folder:

```
git clone https://github.com/calikasten/scripts.git
cd scripts/scripts/fathom-meeting-notes-automation
```

2. If your folders are different, edit `INBOX` in the `.plist` file and `outputFolder` in the `.applescript` file.
3. Run the installer:

```
./install.sh
```

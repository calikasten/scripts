# Scripts
Scripts that automate stuff on MacOS. Last Updated 12/31/2026.

## Communication
[Email Current URL](https://github.com/calikasten/scripts/blob/main/scripts/email-current-url.scpt) <br>
Automatically copies the URL of the active tab from a web browser to the clipboard and sends an email with that URL in the body of the email.

## Utilities
[Connect to AirPods](https://github.com/calikasten/scripts/blob/main/scripts/connect-to-airpods.sh) <br>
Uses [blueutil](https://github.com/toy/blueutil) to force connect to AirPod's MAC address.

[Meeting Light](https://github.com/calikasten/scripts/blob/main/scripts/meeting-light.sh) <br>
A Bash script that turns on a light when the microphone is in use, so people know you're on a call. [OverSight](https://objective-see.org/products/oversight.html) detects the mic, and two Apple Shortcuts (`Busy Light` and `Free Light`) control the light through Apple Home. It covers scheduled and impromptu calls, with no calendar sync.

## Work
[Fathom Meeting Notes Automation](https://github.com/calikasten/scripts/tree/main/scripts/fathom-meeting-notes-automation) <br>
Fathom exports meeting summaries as raw text full of markdown timestamp links, inline bold prefixes, and inconsistent header levels. This pipeline turns each Fathom note into a clean markdown file saved within an Obsidian vault directory.

# Permissions and system protections

- In Privacy & Security, check enabled entries for Full Disk Access, Accessibility, Screen & System Audio Recording, Input Monitoring, Camera, Microphone, Automation (expand each controller to see its targets), Files & Folders, and Local Network as relevant. Check the exact row and switch state. Duplicate names can represent different records, and an old grant may survive uninstalling an app. If the GUI is unavailable, report which grants could not be verified.
- If requested, also check macOS updates, FileVault, firewall, lock-screen password delay, Gatekeeper, SIP, and Sharing settings. The Privacy & Security “Remote Desktop” list is separate from the Sharing switches, including Remote Login. When appropriate, use read-only commands such as `sw_vers`, `fdesetup status`, `spctl --status`, `csrutil status`, and `/usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate` (plus `--getstealthmode` and `--getblockall` for the firewall detail). Treat permission errors and inaccessible entries as unknown.

## Make and verify a change

Use System Settings or the owning app/package manager. Confirm the exact item and intended action before changing anything ambiguous. “Disable” keeps a record with its switch off. “Remove” removes the specific row when the interface supports it. Unloading a job stops the registration for the current runtime, and uninstalling removes software. Choose the action matching the request.

For duplicate names, verify position or another visible identifier immediately before operating. Change one target at a time and verify each result after reopening the pane. If there is no individual remove control, report the supported action and result. Avoid resetting all privacy grants or editing protected databases to remove one record. Prefer vendor uninstallers only after checking their scope, including shared drivers, backups, app data, and unrelated processes. Let the user complete any required administrator authentication.

Report what was found, what changed, and what remains unverified. If a setting reverts or produces unexpected effects, stop repeating the change and recheck the page and the exact target before further action.

## Administrator actions from a remote shell

An administrator password dialog raised over SSH does not reach the GUI
session: `osascript -e 'do shell script "..." with administrator privileges'`
fails immediately, and `launchctl asuser` is blocked. Do not retry either.
Instead, write a `.command` file that runs the approved script with `sudo`
and tees output to a log file, open it in the GUI session (`open file.command`
over SSH works), and let the user type the password in that Terminal window.
Read the log afterwards to verify, then delete the script, `.command`, and
log. The system TCC database is unreadable even as root; to audit system
grants, the user grants Terminal Full Disk Access, the query runs inside
Terminal the same way, and the grant is removed afterwards.

A `.command` window does not close itself when the script finishes.
AppleScript `close` on that window returns success without closing it, and
the profile's "When the shell exits" setting (even "Close the window", set
in Terminal Settings) did not close completed `.command` windows either
(both verified on macOS 26). Plan for the leftover window: after reading
the log, close Terminal only if it was opened solely for this task and no
other windows matter, otherwise tell the user the window is theirs to close.

Apple reference: [Login Items & Extensions](https://support.apple.com/en-gb/guide/mac-help/-mtusr003/mac).

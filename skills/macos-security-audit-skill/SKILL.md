---
name: macos-security-audit-skill
description: Audit macOS login items, background services, extensions, scheduled jobs, privacy permissions, and security settings, then revoke or remove specifically authorized items. Use for macOS security and privacy reviews or cleanup of obsolete grants and startup entries.
---

# macOS security audit and cleanup

Identify the target Mac, macOS version, and account. A remote shell and a graphical session may inspect different hosts or users. Keep audit requests read-only, and use the interface and permission mechanisms available to the current agent.

## Gather evidence

- In System Settings → General → Login Items & Extensions, examine Open at Login, App Background Activity, and relevant extension categories. Inspect `~/Library/LaunchAgents`, `/Library/LaunchAgents`, and `/Library/LaunchDaemons` for third-party jobs. Read plist labels, executables, and trigger keys, and check the relevant `launchctl print` domain (example: `gui/<uid>/<label>` or `system/<label>`). List the current user's `crontab -l` separately. For a system-wide request, check system cron entries and root or other users' crontabs when access permits. A stopped cron or launchd job can still be scheduled.
- In Privacy & Security, check enabled entries for Full Disk Access, Accessibility, Screen & System Audio Recording, Input Monitoring, Camera, Microphone, Automation (expand each controller to see its targets), Files & Folders, and Local Network as relevant. Check the exact row and switch state. Duplicate names can represent different records, and an old grant may survive uninstalling an app. If the GUI is unavailable, report which grants could not be verified.
- If requested, also check macOS updates, FileVault, firewall, lock-screen password delay, Gatekeeper, SIP, and Sharing settings. The Privacy & Security “Remote Desktop” list is separate from the Sharing switches, including Remote Login. When appropriate, use read-only commands such as `sw_vers`, `fdesetup status`, `spctl --status`, and `csrutil status`. Treat permission errors and inaccessible entries as unknown.
- For each item of interest, attribute the owner using its executable, package or bundle ID, and signing evidence when available. Distinguish installed, allowed, registered, scheduled, and actually running. A shell or interpreter name by itself identifies neither the script nor the workflow that granted its permissions. Inspect only necessary keys and avoid exposing environment variables, tokens, service arguments containing secrets, or private logs.

## Make and verify a change

Use System Settings or the owning app/package manager. Confirm the exact item and intended action before changing anything ambiguous. “Disable” keeps a record with its switch off. “Remove” removes the specific row when the interface supports it. Unloading a job stops the registration for the current runtime, and uninstalling removes software. Choose the action matching the request.

For duplicate names, verify position or another visible identifier immediately before operating. Change one target at a time and verify each result after reopening the pane. If there is no individual remove control, report the supported action and result. Avoid resetting all privacy grants or editing protected databases to remove one record. Prefer vendor uninstallers only after checking their scope, including shared drivers, backups, app data, and unrelated processes. Let the user complete any required administrator authentication.

Report what was found, what changed, and what remains unverified. If a setting reverts or produces unexpected effects, stop repeating the change and recheck the page and the exact target before further action.

Apple reference: [Login Items & Extensions](https://support.apple.com/en-gb/guide/mac-help/-mtusr003/mac).

# Syrebrum iPad app

SwiftUI app for iPad, built as a **Swift Playgrounds app package** (`Syrebrum.swiftpm`).
All code is written and checked on the PC; the iPad only runs it.

## Layout

| Path | Purpose |
|---|---|
| `Syrebrum.swiftpm/` | The app. Open this folder in Swift Playgrounds on the iPad. |
| `Syrebrum.swiftpm/Package.swift` | Playgrounds manifest (name, bundle id, icon, orientations). |
| `Syrebrum.swiftpm/SyrebrumApp.swift` | App entry point. |
| `Syrebrum.swiftpm/ContentView.swift` | Main screen: task input, result, local history. |
| `Syrebrum.swiftpm/HistoryItem.swift` | Saved task record. |
| `Syrebrum.swiftpm/PairedServer.swift` | The paired computer (address + access code) and its Keychain storage; parses the pairing link. |
| `Syrebrum.swiftpm/SyrebrumClient.swift` | HTTP client for the computer: `/api/node/hello`, `/api/status`, `/api/chat`. |
| `Syrebrum.swiftpm/ServerConnection.swift` | App-wide connection state and the chat session id. |
| `Syrebrum.swiftpm/SettingsView.swift` | Pair, test and forget the computer. |
| `Syrebrum.swiftpm/Info.plist` | Extra Info.plist keys merged by Playgrounds: allows plain http on the local network. |
| `.github/workflows/ios-build.yml` | GitHub Actions: compiles `Syrebrum.swiftpm` with xcodebuild for the iPad simulator on every push. |

## Workflow

1. Edit code on the PC, commit, push to GitHub.
2. GitHub Actions compiles it on a macOS runner. Red build = fix on the PC before touching the iPad.
3. On the iPad, pull the repo in **Working Copy**, then open `Syrebrum.swiftpm` in Swift Playgrounds
   (Files app, long-press the folder, Open in Playgrounds) and tap Run.

## Pairing with the computer

The app talks to Syrebrum on the PC over the same contract as the phone page and the Android shell:
plain http on the trusted Wi-Fi, the access code as a Bearer token in the Authorization header,
`POST /api/chat` with `{"message", "session_id"}`, answers as `{"ok", "reply", "session_id"}`.

1. On the computer: Syrebrum, Settings, Remote access, turn on "Let my other devices reach this
   computer", then copy the Home Wi-Fi link (it looks like `http://192.168.0.x:5580/phone/index.html#code=...`).
2. On the iPad: open the app, tap the gear, paste the link, tap "Save and test connection".
3. Type a task and tap "Send to Syrebrum". "Demo" still runs the offline simulation.

The address and code live in this iPad's Keychain only (never synced, never backed up off the device).
Nothing in this repo names a real computer: the address is always typed by the owner.

## Notes

- Minimum iPadOS 17.
- The placeholder app icon is fine for running on the iPad. App Store submission needs a real icon asset.
- `.swiftpm/` state folders and build output are ignored by git.

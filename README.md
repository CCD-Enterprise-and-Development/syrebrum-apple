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

## App Store / TestFlight submission

The `appstore.yml` workflow archives, signs and uploads to TestFlight.
It runs on a manual trigger or when you push a tag like `v1.0.0`.

### One-time GitHub secrets to add

Go to **Settings → Secrets and variables → Actions → New repository secret**
for each of these:

| Secret | How to get it |
|---|---|
| `APPLE_DISTRIBUTION_CERT_BASE64` | On a Mac: Keychain Access → export your Apple Distribution cert as a `.p12`, then `base64 -i cert.p12 \| pbcopy` |
| `APPLE_DISTRIBUTION_CERT_PASSWORD` | The password you set when exporting the `.p12` |
| `APPLE_PROV_PROFILE_BASE64` | Download the App Store distribution provisioning profile from developer.apple.com, then `base64 -i profile.mobileprovision \| pbcopy` |
| `ASC_API_KEY_ID` | App Store Connect → Users and Access → Integrations → App Store Connect API → Key ID |
| `ASC_API_ISSUER_ID` | Same page → Issuer ID (UUID at the top) |
| `ASC_API_KEY_BASE64` | Download the `.p8` key (one-time), then `base64 -i AuthKey_xxx.p8 \| pbcopy` |
| `APPLE_TEAM_ID` | developer.apple.com → Account → Membership → Team ID (10 characters) |

### Before first submission

1. Register the bundle ID `com.chefcoindevelopers.syrebrum` at
   developer.apple.com → Certificates, IDs & Profiles → Identifiers.
2. Create an App Store distribution provisioning profile for that ID.
3. Create the app in App Store Connect (name: **Syrebrum**, primary language,
   bundle ID as above, SKU of your choice).

### Release a new build

```bash
git tag v1.0.0
git push origin v1.0.0
```

GitHub Actions will archive, sign and push to TestFlight automatically.
Check App Store Connect → TestFlight for processing status (usually 5–10 min).

## Notes

- Minimum iPadOS 17.
- App icon: 1024×1024 PNG at `AppIcon.xcassets/AppIcon.appiconset/AppIcon.png`.
- `.swiftpm/` state folders and build output are ignored by git.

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
| `ci/project.yml` | XcodeGen spec used only by CI to compile the same sources with `xcodebuild`. |
| `.github/workflows/ios-build.yml` | GitHub Actions: builds for the iPad simulator on every push. |

## Workflow

1. Edit code on the PC, commit, push to GitHub.
2. GitHub Actions compiles it on a macOS runner. Red build = fix on the PC before touching the iPad.
3. On the iPad, pull the repo in **Working Copy**, then open `Syrebrum.swiftpm` in Swift Playgrounds
   (Files app, long-press the folder, Open in Playgrounds) and tap Run.

## Notes

- Minimum iPadOS 17.
- The placeholder app icon is fine for running on the iPad. App Store submission needs a real icon asset.
- `.swiftpm/` state folders and CI-generated Xcode projects are ignored by git.

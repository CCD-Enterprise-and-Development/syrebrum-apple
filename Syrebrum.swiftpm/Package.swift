// swift-tools-version: 5.9

// Swift Playgrounds app manifest for the Syrebrum iPad app.
// Open Syrebrum.swiftpm in Swift Playgrounds on the iPad to build and run.
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "Syrebrum",
    platforms: [
        .iOS("17.0")
    ],
    products: [
        .iOSApplication(
            name: "Syrebrum",
            targets: ["AppModule"],
            bundleIdentifier: "com.chefcoindevelopers.syrebrum",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .bolt),
            accentColor: .presetColor(.teal),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "."
        )
    ]
)

// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MeecodeCapacitorWebsocket",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "MeecodeCapacitorWebsocket",
            targets: ["MeecodeCapacitorWebsocket"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/ionic-team/capacitor-swift-pm.git",
            from: "8.0.0"
        ),
        .package(
            url: "https://github.com/daltoniam/Starscream.git",
            .upToNextMinor(from: "4.0.8")
        )
    ],
    targets: [
        .target(
            name: "MeecodeCapacitorWebsocket",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm"),
                .product(name: "Starscream", package: "Starscream")
            ],
            path: "ios/Plugin",
            exclude: [
                "CapacitorWebsocketPlugin.h",
                "CapacitorWebsocketPlugin.m",
                "Info.plist"
            ]
        )
    ]
)

// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorAndroidUsagestatsmanager",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorAndroidUsagestatsmanager",
            targets: ["CapacitorUsageStatsManagerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorUsageStatsManagerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorUsageStatsManagerPlugin"),
        .testTarget(
            name: "CapacitorUsageStatsManagerPluginTests",
            dependencies: ["CapacitorUsageStatsManagerPlugin"],
            path: "ios/Tests/CapacitorUsageStatsManagerPluginTests")
    ]
)

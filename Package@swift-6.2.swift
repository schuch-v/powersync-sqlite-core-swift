// swift-tools-version: 6.2
import PackageDescription

let packageName = "PowerSyncSQLiteCore"

#if os(Linux)
let core: Target = .binaryTarget(
    name: packageName,
    url: "https://github.com/schuch-v/powersync-sqlite-core/releases/download/swiftpm-linux-v0.5.5-pr1.2/PowerSyncSQLiteCore.artifactbundle.zip",
    checksum: "386eba9b87483fe6cb7c7ed7223eacfc40814149ed2a4bc40fece7a3ae72633e"
)
#else
let core: Target = .binaryTarget(
    name: packageName,
    url: "https://github.com/powersync-ja/powersync-sqlite-core/releases/download/v0.5.5/powersync-sqlite-core.xcframework.zip",
    checksum: "8b23b135ba850ae9e2668f86a556462c110ea15796d6ff77a843e708c967e76b"
)
#endif

let package = Package(
    name: packageName,
    platforms: [
        .iOS(.v11),
        .macOS(.v10_13)
    ],
    products: [
        .library(name: packageName, targets: [core.name])
    ],
    targets: [core]
)

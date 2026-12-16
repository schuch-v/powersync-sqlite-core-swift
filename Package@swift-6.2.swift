// swift-tools-version: 6.2
import PackageDescription

let packageName = "PowerSyncSQLiteCore"

#if os(Linux)
let core: Target = .binaryTarget(
    name: "PowerSyncLinuxCore",
    url: "https://github.com/schuch-v/powersync-sqlite-core-swift/releases/download/linux-core-v0.5.5/PowerSyncLinuxCore.artifactbundle.zip",
    checksum: "ffd3a82c679e58e4f7d34b66a09e382055caac4279b6b8f805b00ecfd2dfdd83"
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

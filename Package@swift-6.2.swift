// swift-tools-version: 6.2
import PackageDescription

let packageName = "PowerSyncSQLiteCore"

#if os(Linux)
let core: Target = .binaryTarget(
    name: "PowerSyncLinuxCore",
    url: "https://github.com/schuch-v/powersync-sqlite-core/releases/download/swiftpm-linux-v0.5.5-pr1.1/PowerSyncLinuxCore.artifactbundle.zip",
    checksum: "dc1dc368efa0038dfd32d8a10f6166af8a367a99498ae3b90b497e9cbe0b9214"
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

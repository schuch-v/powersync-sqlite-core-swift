# Use the PowerSync SQLite core wrapper on Linux

With Swift 6.2 or newer, add this wrapper as a SwiftPM dependency and use its
`PowerSyncSQLiteCore` product. The product and its binary target have the same
name on every platform. On Linux, SwiftPM downloads the [checksum-pinned test
bundle][test-release]; no local ZIP is needed. Only the Linux bundle exposes the
`PowerSyncSQLiteCore` C module, whose header includes `sqlite3.h`. Portable code
should use its own C shim instead of importing that module. Consumers that use
SQLite must provide its headers and link `sqlite3`. SwiftPM needs `unzip` to
unpack the bundle.

The static archives in the test bundle come from the core fork at
`5b54a53b4abab7502071dc35aa5aafd7a7330fda`; the bundle's `provenance.json`
records that source commit and the archive digests. Packaging, notices, and
provenance details live with the [core release tooling][tooling] and in the test
release notes. This asset is a fork-only prerelease, not an official core or
wrapper release.

The manifest selects the artifact by host OS. The native GNU/Linux x86-64 smoke
check opens SQLite, registers the extension, and expects
`SELECT powersync_rs_version()` to return `0.5.5/5b54a53b`. The bundle also
includes AArch64; its final link and runtime are untested. Apple manifests
continue to use the original XCFramework.

[test-release]: https://github.com/schuch-v/powersync-sqlite-core/releases/tag/swiftpm-linux-v0.5.5-pr1.2
[tooling]: https://github.com/schuch-v/powersync-sqlite-core/tree/swiftpm-linux-v0.5.5-pr1.2/tool/swiftpm-linux

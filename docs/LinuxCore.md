# Package the PowerSync SQLite core for Linux

This tool prepares a [SwiftPM static library artifact][se-0482] for
GNU/Linux x86-64 and AArch64. The versioned manifest pins a [public test
bundle][test-bundle] on Linux. No local ZIP is needed to consume the wrapper.

## Generate the local artifact

From this repository's checkout, with Python 3.9 or later:

```sh
python3 tools/linux-core/package-core.py
swift package compute-checksum .build/PowerSyncLinuxCore.artifactbundle.zip
```

The script pins the release inputs and licenses by SHA-256 and copies the
unmodified static archives from [PowerSync SQLite core v0.5.5][release]
into a deterministic ZIP. The expected ZIP checksum is
`ffd3a82c679e58e4f7d34b66a09e382055caac4279b6b8f805b00ecfd2dfdd83`.
The ZIP is written to the checkout's `.build` directory. Use `--output`
to write it elsewhere.

The ZIP includes the upstream Apache-2.0 `LICENSE`, `NOTICE`, and release
SBOM, as well as the redistribution texts and source attributions listed in
[THIRD-PARTY-NOTICES.md](../tools/linux-core/THIRD-PARTY-NOTICES.md).
The pinned [notice source inventory](../tools/linux-core/notice-sources.json)
is also included. The two `.a` files can be verified individually against
the upstream build provenance after extracting the ZIP:

```sh
gh attestation verify path/to/archive.a \
  --repo powersync-ja/powersync-sqlite-core \
  --predicate-type https://slsa.dev/provenance/v1 \
  --source-ref refs/tags/v0.5.5 \
  --source-digest 06ed37dfc14d0c013533f5acfaf2cd05e4cb4316
```

## Use the wrapper on Linux

In a separate Swift package, add the wrapper checkout as a `.package(path: ...)`
dependency and its `PowerSyncSQLiteCore` product as a target dependency. The
artifact provides the `PowerSyncLinuxCore` C module. Consumers that use SQLite
must provide its headers and link SQLite; for example, use a SwiftPM system
library with a module map that links `sqlite3`. SwiftPM also needs `unzip` to
unpack the ZIP.

The Linux manifest requires Swift 6.2 or newer. It selects the bundle by the
host OS that evaluates the manifest, not by the build's target triple. The
wrapper was tested on native Linux x86-64. The bundle includes AArch64, but its
final link and runtime have not been tested. Apple builds still use the original
XCFramework.

The public test bundle is not a wrapper release. Before tagging a wrapper
release, the release workflow must update the Apple XCFramework URL and checksum
in both manifests and separately update the Linux bundle URL and checksum in the
versioned manifest. Both assets must correspond to the same core version.

[se-0482]: https://github.com/swiftlang/swift-evolution/blob/main/proposals/0482-swiftpm-static-library-binary-target-non-apple-platforms.md
[release]: https://github.com/powersync-ja/powersync-sqlite-core/releases/tag/v0.5.5
[test-bundle]: https://github.com/schuch-v/powersync-sqlite-core-swift/releases/download/linux-core-v0.5.5/PowerSyncLinuxCore.artifactbundle.zip

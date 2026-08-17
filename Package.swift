// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MLXUtilsLibrary",
    platforms: [
      .iOS(.v18), .macOS(.v15)
    ],
    products: [
        .library(
            name: "MLXUtilsLibrary",
            targets: ["MLXUtilsLibrary"]
        ),
    ],
    dependencies: [
        // Repointed for Kits. SwiftPM keys package identity on the URL's last path
        // component, so this and KBDocumentKit's ZIPFoundation are both `zipfoundation`:
        // aiming them at different locations makes SwiftPM merge them into a pin that
        // cannot be checked out (upstream's location, the fork's revision). KBDocumentKit
        // needs the fork for Android, where upstream gates in-memory archives to Linux and
        // the Apple platforms, so this side moves to match. The branch is upstream
        // `development` plus that patch.
        .package(url: "https://github.com/KristopherGBaker/ZIPFoundation", branch: "kits-android"),
        .package(url: "https://github.com/ml-explore/mlx-swift", from: "0.29.1")
    ],
    targets: [
        .target(
            name: "MLXUtilsLibrary",
            dependencies: [
                "ZIPFoundation",
                .product(name: "MLX", package: "mlx-swift")
            ]
        ),
        .testTarget(
            name: "MLXUtilsLibraryTests",
            dependencies: ["MLXUtilsLibrary"],
            resources: [
                .copy("Resources")
            ]
        ),
    ]
)

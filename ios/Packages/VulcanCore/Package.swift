// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VulcanCore",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "VulcanCore", targets: ["VulcanCore"])
    ],
    targets: [
        .target(name: "VulcanCore"),
        .testTarget(name: "VulcanCoreTests", dependencies: ["VulcanCore"])
    ]
)

// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "JelloSwift",
    products: [
        .library(name: "JelloSwift", targets: ["JelloSwift"])
    ],
    targets: [
        .target(
            name: "JelloSwift",
            path: "Sources"
        ),
        .testTarget(
            name: "JelloSwiftTests",
            dependencies: ["JelloSwift"]
        )
    ],
    swiftLanguageModes: [.v6]
)

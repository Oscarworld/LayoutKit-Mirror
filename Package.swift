// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "LayoutKit",
    platforms: [
        .iOS(.v11), .tvOS(.v11), .macOS(.v10_13)
    ],
    products: [
        .library(name: "LayoutKit", targets: ["LayoutKit"])
    ],
    targets: [
        .target(
            name: "LayoutKit",
            path: "Sources",
            exclude: ["docs", "ExampleLayouts", "LayoutKit.playground", "LayoutKit.xcodeproj", "LayoutKitObjCSampleApp", "LayoutKitSampleApp", "LayoutKitTests", "Tests"]
        )
    ],
    swiftLanguageVersions: [.v5]
)
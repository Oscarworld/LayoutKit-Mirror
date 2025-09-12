// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "LayoutKit",
    platforms: [
        .iOS(.v12), .tvOS(.v12)
    ],
    products: [
        .library(name: "LayoutKit", targets: ["LayoutKit"])
    ],
    targets: [
        .target(
            name: "LayoutKit",
            path: "Sources",
            exclude: [
                "ObjCSupport",
                "LayoutKit.h",
                "LayoutKitObjC.h",
                "Info.plist",
                "AppKitSupport.swift"
            ]
        ),
        .testTarget(
            name: "LayoutKitTests",
            dependencies: ["LayoutKit"],
            path: "LayoutKitTests",
            exclude: ["Info.plist"]
        )
    ],
    swiftLanguageVersions: [.v5]
)
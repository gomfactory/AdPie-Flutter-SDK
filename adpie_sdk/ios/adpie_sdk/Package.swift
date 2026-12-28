// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "adpie_sdk",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "adpie-sdk", targets: ["adpie_sdk"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/gomfactory/AdPie-iOS-SDK.git", exact: "1.8.1"),
    ],
    targets: [
        .target(
            name: "adpie_sdk",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "spm-adpie-framework", package: "AdPie-iOS-SDK"),
            ],
            publicHeadersPath: "."
        ),
    ]
)

// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "easemob_flutter_callkit",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "easemob-flutter-callkit",
            targets: ["easemob_flutter_callkit"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/easemob/easemob-callkit-iOS.git",
            exact: "5.1.0"
        ),
        .package(
            url: "https://github.com/easemob/HyphenateChat_iOS.git",
            exact: "5.0.0"
        ),
        .package(
            name: "FlutterFramework",
            path: "../FlutterFramework"
        )
    ],
    targets: [
        .target(
            name: "easemob_flutter_callkit",
            dependencies: [
                .product(name: "EaseCallUIKit", package: "easemob-callkit-iOS"),
                .product(name: "HyphenateChat", package: "HyphenateChat_iOS"),
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            path: "Sources/easemob_flutter_callkit"
        )
    ]
)

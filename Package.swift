// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdstirSDKMediationAdapterMaio",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "AdstirAdsMediationAdapterMaio",
            targets: ["AdstirAdsMediationAdapterMaioTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/united-adstir/adstirsdk-swift-package.git",
            exact: "2.17.7"
        ),
        .package(
            url: "https://github.com/imobile/MaioSDK-v2-iOS.git",
            exact: "2.1.6"
        ),
    ],
    targets: [
        .target(
            name: "AdstirAdsMediationAdapterMaioTarget",
            dependencies: [
                .target(name: "AdstirAdsMaioAdapter"),
                .product(name: "MaioSDK", package: "MaioSDK-v2-iOS"),
                .product(name: "AdstirAds", package: "adstirsdk-swift-package"),
            ],
            path: "Sources/AdstirSDKMediationAdapterMaio-Swift-Package"
        ),
        .binaryTarget(
            name: "AdstirAdsMaioAdapter",
            url: "https://dl.ad-stir.com/sdk/spm/2.17.7/AdstirAdsMediationAdapterMaio.xcframework.zip",
            checksum: "2784f1371ca250fc24171b8d38954d3952d2affc1df125d8efc874c11119558d"
        ),
    ]
)

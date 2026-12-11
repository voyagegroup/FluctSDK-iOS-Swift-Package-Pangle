// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "FluctSDKMediationAdapterPangle",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "FluctSDKMediationAdapterPangle",
            targets: ["FluctSDKMediationAdapterPangle"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/voyagegroup/FluctSDK-iOS-Swift-Package.git",
            exact: "6.46.1"
        ),
        .package(
            url: "https://github.com/bytedance/AdsGlobalPackage.git",
            exact: "8.5.0-release.5"
        ),
    ],
    targets: [
        .target(
            name: "FluctSDKMediationAdapterPangle",
            dependencies: [
                .product(name: "FluctSDK", package: "FluctSDK-iOS-Swift-Package"),
                .product(name: "AdsGlobalPackage", package: "AdsGlobalPackage")
            ],
            publicHeadersPath: "include"
        ),
    ]
)

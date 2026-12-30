// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["PTGAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.34")
    ],
    targets: [
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/e6b71867d4a94cb3be29aa1a059a87c6c27ce8e19c51ffece20e0d3036f136c5/WindMillPTGAdapter.xcframework.zip", checksum: "e6b71867d4a94cb3be29aa1a059a87c6c27ce8e19c51ffece20e0d3036f136c5"),
        .target(name: "PTGAdapterSupport", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)

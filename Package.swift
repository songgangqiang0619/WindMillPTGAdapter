// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["PTGAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-spm.git", exact: "5.12.1"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/39b442b150a2d51fc5e7b949e6b35fa11c888be422c7d5092a82a24d03fc3ef6/WindMillPTGAdapter.xcframework.zip", checksum: "39b442b150a2d51fc5e7b949e6b35fa11c888be422c7d5092a82a24d03fc3ef6"),
        .target(name: "PTGAdapterSupport", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-spm"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)

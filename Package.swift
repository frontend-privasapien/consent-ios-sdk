// swift-tools-version: 5.9
import PackageDescription

// The iOS SDK as an app adds it: this repository's URL and a version tag (D39). Swift Package Manager reads this file
// from the root of the repository. The Swift sources are the ones in ios-sdk/, and ConsentCore is the zip that
// ios-sdk/scripts/release.sh builds and whose URL and checksum it writes below. Until the first release they are
// placeholders, so do not tag a commit that still has them.
// ios-sdk/Package.swift is the same package with a local framework, for working in this repository.
let package = Package(
    name: "ConsentSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "ConsentSDK", targets: ["ConsentSDK"]),
    ],
    targets: [
        .binaryTarget(
            name: "ConsentCore",
            url: "https://consent-manager-sdk.s3.us-east-1.amazonaws.com/ios-sdk/2.3.0-beta.1/ConsentCore.xcframework.zip",
            checksum: "7eae881c609388c78a31c1c729088f0b54e4b02a7b9d544d326039a7be4eac56"
        ),
        .target(name: "ConsentSDK", dependencies: ["ConsentCore"], path: "ios-sdk/Sources/ConsentSDK"),
    ]
)

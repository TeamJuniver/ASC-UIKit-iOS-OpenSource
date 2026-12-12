// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SharedFrameworks",
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "SharedFrameworks",
            targets: ["SharedFrameworks", "AmitySDK", "Realm", "RealmSwift", "AmityLiveVideoBroadcastKit", "AmityVideoPlayerKit", "MobileVLCKit"]),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        // .package(url: /* package url */, from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages this package depends on.
        .target(
            name: "SharedFrameworks",
            dependencies: []),
        .binaryTarget(
                    name: "AmitySDK",
                    url: "https://sdk.amity.co/sdk-release/ios-uikit-frameworks/4.16.7/AmitySDK.xcframework.zip",
                    checksum: "31b77b5542830ee0e56fc938f0139b73b412ff02db8b6ac02e9c2381d90f8edf"
                ),
        .binaryTarget(
                    name: "Realm",
                    url: "https://sdk.amity.co/sdk-release/ios-uikit-frameworks/4.16.7/Realm.xcframework.zip",
                    checksum: "a61811fd0ef6bbd2f94cb8a0bc41e56eff52507b84fd760b7e3ee5e48e62d0d5"
                ),
         .binaryTarget(
                    name: "RealmSwift",
                    // Local copy of Amity 4.16.7 RealmSwift (checksum 428f69c9...) with its .swiftinterface files
                    // rewritten to use `Realm::` module selectors, so Xcode 27 (Swift 6.4) can rebuild them.
                    path: "LocalBinaries/RealmSwift.xcframework"
                ),
        .binaryTarget(
                    name: "AmityLiveVideoBroadcastKit",
                    url: "https://sdk.amity.co/sdk-release/ios-uikit-frameworks/4.16.7/AmityLiveVideoBroadcastKit.xcframework.zip",
                    checksum: "e7029fc2839851b61c601a4ebc302927ba8d1e8be9a297ee759303fc0a96fc24"
                ),
        .binaryTarget(
                    name: "AmityVideoPlayerKit",
                    url: "https://sdk.amity.co/sdk-release/ios-uikit-frameworks/4.16.7/AmityVideoPlayerKit.xcframework.zip",
                    checksum: "412f9f2895799892971db2008125cb48f6c61893feb54aea9099785b96693293"
                ),
        .binaryTarget(
                    name: "MobileVLCKit",
                    url: "https://sdk.amity.co/sdk-release/ios-frameworks/6.8.0/MobileVLCKit.xcframework.zip",
                    checksum: "23224e65575cdc18314937efb1af0ce8791f1ed567440e52fb0b6e37621bb9f3"
                ),
    ]
)


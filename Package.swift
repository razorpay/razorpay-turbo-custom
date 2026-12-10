// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "RazorpayTurboCustom",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "RazorpayTurboCustom-Headless",
            targets: [
                "RazorpayTurboCustomDependencies",
                "CommonLibrary",
                "Sentry",
                "two_party",
                "RazorpayTurboUPI",
                "TurboUpiPlugin"
            ]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/razorpay/razorpay-customui-pod.git", from: "2.2.0")
    ],
    targets: [
        .target(
            name: "RazorpayTurboCustomDependencies",
            dependencies: [
                .product(name: "RazorpayCustomUI", package: "razorpay-customui-pod")
            ],
            path: "Sources/RazorpayTurboCustomDependencies"
        ),
        .binaryTarget(
            name: "CommonLibrary",
            url: "https://github.com/razorpay/razorpay-turbo-custom/releases/download/2.1.11-rc.1/CommonLibrary.xcframework.zip",
            checksum: "2e5a6942fe8876faa973e6262cd3eb39eba79975339bf23a37f7e756a66954bd"
        ),
        .binaryTarget(
            name: "Sentry",
            url: "https://github.com/razorpay/razorpay-turbo-custom/releases/download/2.1.11-rc.1/Sentry.xcframework.zip",
            checksum: "bc58a5edc48c6579d9fed028e7454dcf7c5d7e2f3c5a8c5f19e8119c03a92a1d"
        ),
        .binaryTarget(
            name: "two_party",
            url: "https://github.com/razorpay/razorpay-turbo-custom/releases/download/2.1.11-rc.1/two_party.xcframework.zip",
            checksum: "bbc3f8cc2e83584578a990816247c74e83973a118f1d473930e56aa885094d3d"
        ),
        .binaryTarget(
            name: "RazorpayTurboUPI",
            url: "https://github.com/razorpay/razorpay-turbo-custom/releases/download/2.1.11-rc.1/RazorpayTurboUPI.xcframework.zip",
            checksum: "ca32ce4dc6db7e17033d61ad364a92a329b928112c949461453ac0ca7eb58959"
        ),
        .binaryTarget(
            name: "TurboUpiPlugin",
            url: "https://github.com/razorpay/razorpay-turbo-custom/releases/download/2.1.11-rc.1/TurboUpiPlugin.xcframework.zip",
            checksum: "37da3bd56380d3ce643f241614ebdd24ffa73bd570c5d4edb4ca98db0a4f73f1"
        )
    ]
)

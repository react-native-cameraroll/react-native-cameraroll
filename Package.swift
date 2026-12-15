// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "react-native-cameraroll",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "react-native-cameraroll", targets: ["react-native-cameraroll"]),
    ],
    // Paths are relative to the symlink React Native creates in the app's ios/build/generated/autolinking/libs.
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .target(
            name: "react-native-cameraroll",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: "ios",
            exclude: ["RNCCameraRoll.xcodeproj", "RNCCameraroll.xcworkspace", "RNCCameraroll.podspec"],
            resources: [.process("PrivacyInfo.xcprivacy")],
            publicHeadersPath: ".",
            // A CocoaPods build of this library gets the same defines.
            // Without RCT_NEW_ARCH_ENABLED the library compiles its old architecture code paths.
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx20
)

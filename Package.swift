// swift-tools-version: 5.9
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see the podspec.
// The two React Native packages are resolved by the autolinker relative to
// build/generated/autolinking/libs/<name> in the app.
let package = Package(
  name: "RNMovableInk",
  platforms: [.iOS(.v15)],
  products: [
    .library(name: "RNMovableInk", targets: ["RNMovableInk"]),
  ],
  dependencies: [
    .package(name: "ReactNative", path: "../../../../xcframeworks"),
    .package(name: "React-GeneratedCode", path: "../../../ios"),
    .package(url: "https://github.com/movableink/ios-sdk", from: "3.0.0"),
  ],
  targets: [
    .target(
      name: "RNMovableInkSwift",
      dependencies: [
        .product(name: "MovableInk", package: "ios-sdk"),
        .product(name: "ReactHeaders", package: "ReactNative"),
        .product(name: "ReactNativeHeaders", package: "ReactNative"),
        .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
        .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
      ],
      path: "ios",
      sources: ["RNMovableInk.swift"]
    ),
    .target(
      name: "RNMovableInk",
      dependencies: [
        "RNMovableInkSwift",
        .product(name: "ReactHeaders", package: "ReactNative"),
        .product(name: "ReactNativeHeaders", package: "ReactNative"),
        .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
        .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
      ],
      path: "ios",
      sources: ["RNMovableInk.m"],
      publicHeadersPath: "include",
      cSettings: [
        .define("RCT_NEW_ARCH_ENABLED", to: "1"),
      ]
    ),
  ]
)

// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-InMobi-Adapter-Swift-Package",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "InMobiAdapter", targets: ["InMobiAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/InMobi/InMobiSDK-Swift-Package", exact: "11.6.0"),
    .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", "9.0.0"..<"10.0.0"),
  ],
  targets: [
    .target(
      name: "InMobiAdapter",
      dependencies: [
        "InMobiAdapterSDK",
        .product(name: "InMobiSDK", package: "InMobiSDK-Swift-Package"),
        .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
      ]
    ),
    .binaryTarget(
      name: "InMobiAdapterSDK",
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/inmobi-adapter/5.12.0/ISInMobiAdapter5.12.0.zip",
      checksum: "3a1cd37bd67d01890230d53b6a47acb63206fbc80ef54896ea38a59695cf2df5"
    )
  ]
)

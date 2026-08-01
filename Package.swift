// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "Fortface",
  platforms: [.iOS(.v13)],
  products: [
    .library(name: "Fortface", targets: ["FortfaceBundle"])
  ],
  targets: [
    .target(
      name: "FortfaceBundle",
      dependencies: [
        "FortfaceBinary",
        "IDLiveFaceIAD",
        "IDLiveFaceDetection",
        "IDLiveFaceCamera"
      ]
    ),
    .binaryTarget(
      name: "FortfaceBinary",
      path: "Fortface.xcframework"
    ),
    .binaryTarget(
      name: "IDLiveFaceIAD",
      path: "Binaries/IDLiveFaceIAD.xcframework"
    ),
    .binaryTarget(
      name: "IDLiveFaceDetection",
      path: "Binaries/IDLiveFaceDetection.xcframework"
    ),
    .binaryTarget(
      name: "IDLiveFaceCamera",
      path: "Binaries/IDLiveFaceCamera.xcframework"
    )
  ]
)

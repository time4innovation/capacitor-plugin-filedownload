// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorPluginFiledownload",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "CapacitorPluginFiledownload",
            targets: ["FileDownloadPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", branch: "main"),
        .package(url: "https://github.com/Alamofire/Alamofire.git", .upToNextMajor(from: "5.0.0"))
    ],
    targets: [
        .target(
            name: "FileDownloadPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Alamofire", package: "Alamofire")
            ],
            path: "ios/Plugin")
    ]
)

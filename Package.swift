// swift-tools-version: 6.2
import PackageDescription

let package: Package = .init(
    name: "dollup",
    products: [
        .plugin(
            name: "DollupPlugin",
            targets: ["DollupPlugin"]
        ),
        .plugin(
            name: "DollupPluginCheck",
            targets: ["DollupPluginCheck"]
        ),
        .executable(
            name: "dollup",
            targets: ["DollupBinary"]
        ),
    ],
    targets: [
        binary,

        .plugin(
            name: "DollupPlugin",
            capability: .command(
                intent: .custom(
                    verb: "dollup",
                    description: "format source files"
                ),
                permissions: [.writeToPackageDirectory(reason: "code formatter")],
            ),
            dependencies: [
                .target(name: "DollupBinary"),
            ]
        ),
        .plugin(
            name: "DollupPluginCheck",
            capability: .command(
                intent: .custom(
                    verb: "dollup-check",
                    description: "check source files"
                ),
            ),
            dependencies: [
                .target(name: "DollupBinary"),
            ]
        ),
    ]
)

var binary: Target {
    var url: String {
        #if os(macOS)
        "https://get.rarestype.com/dollup/1.4.1/macOS-arm64/dollup.artifactbundle.zip"
        #elseif arch(x86_64)
        "https://get.rarestype.com/dollup/1.4.1/Linux-x86_64/dollup.artifactbundle.zip"
        #else
        "https://get.rarestype.com/dollup/1.4.1/Linux-aarch64/dollup.artifactbundle.zip"
        #endif
    }
    var checksum: String {
        #if os(macOS)
        "e7ec19fcfe8d39b1bd2c0538ffb56135c150a716a4bc73c33bc04cb8f07bf907"
        #elseif arch(x86_64)
        "5fca0645e0f39868ac025d103bb43c94f1381c8f86529d40cbe6cc4904f4b5f8"
        #else
        "8cb94b51b83a3285aa4bdb993bf2ccf4d89f470abf0d3d3851e4cf802295cdc5"
        #endif
    }

    return .binaryTarget(
        name: "DollupBinary",
        url: url,
        checksum: checksum
    )
}

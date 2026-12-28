// swift-tools-version: 6.0
// This Source Code Form is subject to the terms of the Mozilla Public License, v. 2.0.
// If a copy of the MPL was not distributed with this file, You can obtain one at
// https://mozilla.org/MPL/2.0/.
import Foundation
import PackageDescription

// The built library, from this version's GitHub release. A build of your own in Vendor/
// (see README) is used instead when it's there.
func builtLibrary(_ name: String, version: String, checksum: String) -> Target {
    if FileManager.default.fileExists(atPath: "\(Context.packageDirectory)/Vendor/\(name).xcframework") {
        return .binaryTarget(name: name, path: "Vendor/\(name).xcframework")
    }
    return .binaryTarget(
        name: name, url: "https://github.com/OWCramer/shiori-ffmpeg/releases/download/\(version)/\(name).xcframework.zip",
        checksum: checksum)
}

// FFmpeg's libavformat, libavcodec and libavutil in one static library, as the module CFFmpeg.
let package = Package(
    name: "shiori-ffmpeg",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "ShioriFFmpeg", targets: ["ShioriFFmpeg"]),
    ],
    targets: [
        // Written by the Release workflow.
        builtLibrary("ShioriFFmpeg",
                     version: "0.1.0",
                     checksum: "7cb14c41f794220f71b3fded535666d40e8584f58d988b51474b2fd2cdba7e23"),
    ]
)

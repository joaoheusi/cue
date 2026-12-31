import Foundation
import Testing
@testable import CueKit

@Suite struct ScreenshotTests {
    let home = URL(filePath: "/Users/tester", directoryHint: .isDirectory)
    let desktop = URL(filePath: "/Users/tester/Desktop", directoryHint: .isDirectory)

    func folder(_ location: String?, exists: Bool = true) -> URL {
        Screenshot.folder(location: location, home: home) { _ in exists }
    }

    @Test func folderComesFromTheLocationPreference() {
        #expect(folder(nil) == desktop)
        #expect(folder("") == desktop)
        #expect(folder("  ") == desktop)
        #expect(folder("/Users/tester/Pictures/Shots").path == "/Users/tester/Pictures/Shots")
        #expect(folder("/Users/tester/Pictures/Shots/").path == "/Users/tester/Pictures/Shots")
        #expect(folder("~/Pictures").path == "/Users/tester/Pictures")
        #expect(folder("~").path == "/Users/tester")
        #expect(folder("/Volumes/Work/../Shots").path == "/Volumes/Shots")
    }

    @Test func folderFallsBackToDesktopWhenTheLocationIsNotAFolder() {
        #expect(folder("/Users/tester/Gone", exists: false) == desktop)
        #expect(folder("Pictures") == desktop)
        #expect(folder("~someone/Pictures") == desktop)
    }

    @Test func createdSkipsTheEpochDateMacOS27Reports() {
        let epoch = Date(timeIntervalSince1970: 0)
        let start = Date(timeIntervalSince1970: 1_000_000)
        let old = start.addingTimeInterval(-1), new = start.addingTimeInterval(1)
        #expect(Screenshot.created(fileSystem: new, content: old) == new)
        #expect(Screenshot.created(fileSystem: nil, content: new) == new)
        #expect(Screenshot.created(fileSystem: epoch, content: epoch) == nil)

        var filter = ScreenshotFilter(start: start)
        let cases: [(content: Date?, admitted: Bool)] = [(new, true), (old, false), (nil, false)]
        for (index, item) in cases.enumerated() {
            let created = Screenshot.created(fileSystem: epoch, content: item.content)
            #expect(filter.admit(path: "/\(index).png", type: "public.png", created: created) == item.admitted)
        }
    }

    @Test func filterAdmitsOnlyNewScreenshotImagesOnce() {
        let start = Date(timeIntervalSince1970: 1_000_000)
        let after = start.addingTimeInterval(1)
        var filter = ScreenshotFilter(start: start)
        let cases: [(path: String, type: String?, created: Date?, admitted: Bool)] = [
            ("/a.png", "public.png", after, true),
            ("/a.png", "public.png", after, false),
            ("/b.jpg", "public.jpeg", start, true),
            ("/c.heic", "public.heic", after, true),
            ("/d.tiff", "public.tiff", after, true),
            ("/old.png", "public.png", start.addingTimeInterval(-1), false),
            ("/clip.mov", "com.apple.quicktime-movie", after, false),
            ("/shot.pdf", "com.adobe.pdf", after, false),
            ("/unknown.png", nil, after, false),
            ("/undated.png", "public.png", nil, false),
        ]
        for item in cases {
            let admitted = filter.admit(path: item.path, type: item.type, created: item.created)
            #expect(admitted == item.admitted, "\(item.path)")
        }
    }
}

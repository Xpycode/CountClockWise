import Cocoa
let output = CommandLine.arguments[1]
try FileManager.default.createDirectory(atPath: output, withIntermediateDirectories: true)
for size in [16, 32, 128, 256, 512] {
    for scale in [1, 2] {
        let pixels = size * scale
        let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: pixels, pixelsHigh: pixels, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
        let transform = NSAffineTransform()
        transform.scale(by: CGFloat(pixels) / 1024)
        transform.concat()
        NSColor(calibratedWhite: 0.10, alpha: 1).setFill()
        NSBezierPath(roundedRect: NSRect(x: 80, y: 80, width: 864, height: 864), xRadius: 185, yRadius: 185).fill()
        // Timecode clock: a full hh:mm:ss:ff readout with the orange frames segment
        // at its right edge — the app's own face, instead of analog hands.
        func readout(at size: CGFloat) -> NSAttributedString {
            let font = NSFont.monospacedDigitSystemFont(ofSize: size, weight: .bold)
            let result = NSMutableAttributedString(string: "12:34:43", attributes: [
                .font: font,
                .foregroundColor: NSColor(calibratedWhite: 0.95, alpha: 1)
            ])
            result.append(NSAttributedString(string: ":21", attributes: [
                .font: font,
                .foregroundColor: NSColor.systemOrange
            ]))
            return result
        }
        var fontSize: CGFloat = 240
        var readoutText = readout(at: fontSize)
        while readoutText.size().width > 740 && fontSize > 40 {
            fontSize -= 4
            readoutText = readout(at: fontSize)
        }
        let readoutSize = readoutText.size()
        readoutText.draw(at: NSPoint(x: 512 - readoutSize.width / 2, y: 512 - readoutSize.height / 2))
        NSGraphicsContext.restoreGraphicsState()
        let suffix = scale == 2 ? "@2x" : ""
        let file = "\(output)/icon_\(size)x\(size)\(suffix).png"
        try rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: file))
    }
}

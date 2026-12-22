import AppKit
import CoreGraphics

let outPath = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "icon_1024.png"
let size: CGFloat = 1024

guard let rep = NSBitmapImageRep(
    bitmapDataPlanes: nil,
    pixelsWide: Int(size),
    pixelsHigh: Int(size),
    bitsPerSample: 8,
    samplesPerPixel: 4,
    hasAlpha: true,
    isPlanar: false,
    colorSpaceName: .deviceRGB,
    bytesPerRow: 0,
    bitsPerPixel: 0
) else {
    fputs("Failed to create bitmap rep\n", stderr)
    exit(1)
}

NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
guard let ctx = NSGraphicsContext.current?.cgContext else { exit(1) }

// macOS Big Sur+ squircle safe padding (~100px inset on 1024px canvas)
let inset: CGFloat = 92
let cardRect = CGRect(x: inset, y: inset, width: size - inset * 2, height: size - inset * 2)
let radius: CGFloat = 190
let cardPath = CGPath(roundedRect: cardRect, cornerWidth: radius, cornerHeight: radius, transform: nil)

// Subtle drop shadow under icon card
ctx.saveGState()
ctx.setShadow(offset: CGSize(width: 0, height: -14), blur: 32, color: NSColor(white: 0, alpha: 0.42).cgColor)
ctx.addPath(cardPath)
ctx.setFillColor(NSColor(red: 0.10, green: 0.08, blue: 0.07, alpha: 1).cgColor)
ctx.fillPath()
ctx.restoreGState()

// Clip to rounded icon squircle
ctx.saveGState()
ctx.addPath(cardPath)
ctx.clip()

// 1. Warm Washi Dusk Sky Gradient
let colors = [
    NSColor(red: 0.89, green: 0.65, blue: 0.46, alpha: 1).cgColor,
    NSColor(red: 0.93, green: 0.86, blue: 0.72, alpha: 1).cgColor,
    NSColor(red: 0.86, green: 0.80, blue: 0.68, alpha: 1).cgColor
] as CFArray
if let grad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0.0, 0.52, 1.0]) {
    ctx.drawLinearGradient(grad, start: CGPoint(x: size * 0.5, y: inset), end: CGPoint(x: size * 0.5, y: size - inset), options: [])
}

// 2. Massive Vermilion Autumn Sun
let sunCenter = CGPoint(x: size * 0.50, y: size * 0.56)
let sunR: CGFloat = 235
ctx.setFillColor(NSColor(red: 0.78, green: 0.19, blue: 0.15, alpha: 1).cgColor)
ctx.fillEllipse(in: CGRect(x: sunCenter.x - sunR, y: sunCenter.y - sunR, width: sunR * 2, height: sunR * 2))

// Woodblock sunlit bands across lower sun
ctx.saveGState()
ctx.addEllipse(in: CGRect(x: sunCenter.x - sunR, y: sunCenter.y - sunR, width: sunR * 2, height: sunR * 2))
ctx.clip()
ctx.setFillColor(NSColor(red: 0.96, green: 0.88, blue: 0.74, alpha: 0.16).cgColor)
ctx.fill(CGRect(x: sunCenter.x - sunR, y: sunCenter.y - 125, width: sunR * 2, height: 28))
ctx.fill(CGRect(x: sunCenter.x - sunR, y: sunCenter.y - 172, width: sunR * 2, height: 18))
ctx.restoreGState()

// 3. Layered Sumi-e Mountain Silhouette
ctx.setFillColor(NSColor(red: 0.25, green: 0.20, blue: 0.19, alpha: 0.92).cgColor)
ctx.beginPath()
ctx.move(to: CGPoint(x: 80, y: 80))
ctx.addLine(to: CGPoint(x: 80, y: 390))
ctx.addLine(to: CGPoint(x: 285, y: 495))
ctx.addLine(to: CGPoint(x: 470, y: 412))
ctx.addLine(to: CGPoint(x: 690, y: 465))
ctx.addLine(to: CGPoint(x: 944, y: 365))
ctx.addLine(to: CGPoint(x: 944, y: 80))
ctx.closePath()
ctx.fillPath()

// 4. Deep Obsidian Temple Bridge Deck & Foreground Silhouette
ctx.setFillColor(NSColor(red: 0.08, green: 0.07, blue: 0.06, alpha: 1).cgColor)
ctx.fill(CGRect(x: 80, y: 80, width: 864, height: 265))

// Vermilion Bridge Rail Highlight
ctx.setFillColor(NSColor(red: 0.48, green: 0.13, blue: 0.10, alpha: 1).cgColor)
ctx.fill(CGRect(x: 80, y: 345, width: 864, height: 16))

// 5. Iconic Ronin Kasa Hat & Sweeping Calligraphic Katana Slash across the Crimson Sun!
// Conical bamboo kasa hat silhouette
ctx.setFillColor(NSColor(red: 0.09, green: 0.08, blue: 0.07, alpha: 1).cgColor)
ctx.beginPath()
ctx.move(to: CGPoint(x: 245, y: 415))
ctx.addQuadCurve(to: CGPoint(x: 512, y: 525), control: CGPoint(x: 395, y: 490))
ctx.addQuadCurve(to: CGPoint(x: 775, y: 415), control: CGPoint(x: 630, y: 490))
ctx.addQuadCurve(to: CGPoint(x: 245, y: 415), control: CGPoint(x: 512, y: 388))
ctx.closePath()
ctx.fillPath()

// Gold rim gleam on kasa hat
ctx.setStrokeColor(NSColor(red: 0.85, green: 0.66, blue: 0.34, alpha: 0.85).cgColor)
ctx.setLineWidth(7)
ctx.beginPath()
ctx.move(to: CGPoint(x: 252, y: 416))
ctx.addQuadCurve(to: CGPoint(x: 512, y: 522), control: CGPoint(x: 395, y: 488))
ctx.addQuadCurve(to: CGPoint(x: 768, y: 416), control: CGPoint(x: 630, y: 488))
ctx.strokePath()

// Flowing crimson scarf ribbon sweeping right
ctx.setFillColor(NSColor(red: 0.82, green: 0.16, blue: 0.16, alpha: 1).cgColor)
ctx.beginPath()
ctx.move(to: CGPoint(x: 470, y: 382))
ctx.addQuadCurve(to: CGPoint(x: 810, y: 320), control: CGPoint(x: 650, y: 395))
ctx.addLine(to: CGPoint(x: 770, y: 292))
ctx.addQuadCurve(to: CGPoint(x: 465, y: 350), control: CGPoint(x: 625, y: 356))
ctx.closePath()
ctx.fillPath()

// Razor-tapered diagonal katana blade gleam slicing cleanly below the hanko stamp!
ctx.setFillColor(NSColor(red: 0.97, green: 0.96, blue: 0.92, alpha: 0.98).cgColor)
ctx.beginPath()
ctx.move(to: CGPoint(x: 245, y: 245))
ctx.addQuadCurve(to: CGPoint(x: 752, y: 695), control: CGPoint(x: 525, y: 500))
ctx.addQuadCurve(to: CGPoint(x: 268, y: 222), control: CGPoint(x: 540, y: 465))
ctx.closePath()
ctx.fillPath()

// Gold katana tsuba guard & dark wrapped hilt at bottom-left
ctx.saveGState()
ctx.translateBy(x: 256, y: 234)
ctx.rotate(by: 0.72)
ctx.setFillColor(NSColor(red: 0.85, green: 0.65, blue: 0.28, alpha: 1).cgColor)
ctx.fill(CGRect(x: -8, y: -32, width: 14, height: 64))
ctx.setFillColor(NSColor(red: 0.14, green: 0.11, blue: 0.10, alpha: 1).cgColor)
ctx.fill(CGRect(x: -76, y: -11, width: 68, height: 22))
ctx.restoreGState()

// 6. Vermilion Hanko Stamp '風' in Upper-Right Corner
let stampRect = CGRect(x: 716, y: 716, width: 132, height: 132)
ctx.setFillColor(NSColor(red: 0.78, green: 0.16, blue: 0.16, alpha: 0.94).cgColor)
let stampPath = CGPath(roundedRect: stampRect, cornerWidth: 16, cornerHeight: 16, transform: nil)
ctx.addPath(stampPath)
ctx.fillPath()

let kanjiStr = NSAttributedString(
    string: "風",
    attributes: [
        .font: NSFont(name: "Hiragino Mincho ProN W6", size: 84) ?? NSFont.boldSystemFont(ofSize: 82),
        .foregroundColor: NSColor(red: 0.96, green: 0.92, blue: 0.84, alpha: 1)
    ]
)
let kSize = kanjiStr.size()
kanjiStr.draw(at: CGPoint(
    x: stampRect.midX - kSize.width * 0.5,
    y: stampRect.midY - kSize.height * 0.5 + 3
))

// 7. Crisp Dark Sumi-Ink Inner Frame Stroke
ctx.addPath(cardPath)
ctx.setStrokeColor(NSColor(red: 0.11, green: 0.09, blue: 0.08, alpha: 0.65).cgColor)
ctx.setLineWidth(14)
ctx.strokePath()

ctx.restoreGState()
NSGraphicsContext.restoreGraphicsState()

guard let pngData = rep.representation(using: .png, properties: [:]) else {
    fputs("Failed to encode PNG\n", stderr)
    exit(1)
}
try pngData.write(to: URL(fileURLWithPath: outPath))
print("Wrote icon PNG to \(outPath)")

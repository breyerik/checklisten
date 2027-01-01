// Zeichnet das App-Symbol der Bauleitung: Haus mit Haken in den Farben von Oryx AI,
// unten rechts klein der Oryx-Kopf (gleiche Form wie das Symbol von Oryx AI).
// Aufruf im Projektordner: swift scripts/icon.swift .
import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

let seite: CGFloat = 1024
let raum = CGColorSpace(name: CGColorSpace.sRGB)!

func farbe(_ hex: UInt32, _ deckkraft: CGFloat = 1) -> CGColor {
    CGColor(colorSpace: raum, components: [CGFloat(hex >> 16 & 255) / 255, CGFloat(hex >> 8 & 255) / 255, CGFloat(hex & 255) / 255, deckkraft])!
}

// Farben von Oryx AI
let grund: UInt32 = 0x141418, hell: UInt32 = 0xE9E6DC, sand: UInt32 = 0xE6C48C

func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }

func horn(_ bild: CGContext, von b: CGPoint, bis t: CGPoint, breite w: CGFloat, bogen k: CGFloat, ton: UInt32) {
    let dx = t.x - b.x, dy = t.y - b.y, l = (dx * dx + dy * dy).squareRoot()
    let n = p(-dy / l, dx / l), m = p((b.x + t.x) / 2, (b.y + t.y) / 2)
    bild.move(to: p(b.x + n.x * w / 2, b.y + n.y * w / 2))
    bild.addQuadCurve(to: t, control: p(m.x + n.x * (k + w / 3), m.y + n.y * (k + w / 3)))
    bild.addQuadCurve(to: p(b.x - n.x * w / 2, b.y - n.y * w / 2), control: p(m.x + n.x * (k - w / 3), m.y + n.y * (k - w / 3)))
    bild.closePath()
    bild.setFillColor(farbe(ton))
    bild.fillPath()
}

func vieleck(_ bild: CGContext, _ punkte: [CGPoint], ton: UInt32) {
    bild.addLines(between: punkte)
    bild.closePath()
    bild.setFillColor(farbe(ton))
    bild.fillPath()
}

/// Der Oryx-Kopf von vorn, Maße wie im Symbol von Oryx AI (Feld 1024, Mitte des Kopfes bei 512/496).
func oryxKopf(_ b: CGContext) {
    horn(b, von: p(462, 470), bis: p(330, 96), breite: 46, bogen: -26, ton: sand)
    horn(b, von: p(562, 470), bis: p(694, 96), breite: 46, bogen: 26, ton: sand)
    vieleck(b, [p(404, 500), p(262, 452), p(300, 556), p(396, 572)], ton: hell)
    vieleck(b, [p(620, 500), p(762, 452), p(724, 556), p(628, 572)], ton: hell)
    vieleck(b, [p(420, 452), p(604, 452), p(644, 590), p(572, 850), p(512, 896), p(452, 850), p(380, 590)], ton: hell)
    vieleck(b, [p(512, 478), p(556, 540), p(512, 612), p(468, 540)], ton: grund)
    vieleck(b, [p(404, 584), p(456, 566), p(496, 812), p(470, 818)], ton: grund)
    vieleck(b, [p(620, 584), p(568, 566), p(528, 812), p(554, 818)], ton: grund)
    vieleck(b, [p(486, 838), p(538, 838), p(512, 872)], ton: grund)
}

/// Das ganze Symbol. `anteil` verkleinert das Motiv um die Mitte (für das maskable-Icon, das rundum beschnitten wird).
func symbol(anteil: CGFloat = 1) -> CGImage {
    let b = CGContext(data: nil, width: Int(seite), height: Int(seite), bitsPerComponent: 8, bytesPerRow: 0, space: raum,
                      bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
    b.translateBy(x: 0, y: seite)
    b.scaleBy(x: 1, y: -1)
    b.setFillColor(farbe(grund))
    b.fill(CGRect(x: 0, y: 0, width: seite, height: seite))
    let schein = CGGradient(colorsSpace: raum, colors: [farbe(0x33333B, 0.9), farbe(grund, 0)] as CFArray, locations: [0, 1])!
    b.drawRadialGradient(schein, startCenter: p(512, 560), startRadius: 0, endCenter: p(512, 560), endRadius: 560, options: [])
    b.setLineCap(.round)
    b.setLineJoin(.round)

    b.translateBy(x: 512, y: 512)
    b.scaleBy(x: anteil, y: anteil)
    b.translateBy(x: -512, y: -512)

    // Platz für den kleinen Oryx-Kopf: ein Kreis unten rechts, aus dem Haus ausgespart.
    let kreisMitte = p(758, 762), kreisRadius: CGFloat = 192
    let kreis = CGRect(x: kreisMitte.x - kreisRadius, y: kreisMitte.y - kreisRadius, width: kreisRadius * 2, height: kreisRadius * 2)

    // Haus mit Haken
    b.saveGState()
    b.addRect(CGRect(x: -2000, y: -2000, width: 5000, height: 5000))
    b.addEllipse(in: kreis)
    b.clip(using: .evenOdd)
    b.translateBy(x: 472, y: 500)
    b.scaleBy(x: 0.9, y: 0.9)
    b.translateBy(x: -512, y: -545)
    let r: CGFloat = 56
    b.move(to: p(512, 190))
    b.addLine(to: p(890, 444))
    b.addLine(to: p(796, 444))
    b.addLine(to: p(796, 900 - r))
    b.addQuadCurve(to: p(796 - r, 900), control: p(796, 900))
    b.addLine(to: p(230 + r, 900))
    b.addQuadCurve(to: p(230, 900 - r), control: p(230, 900))
    b.addLine(to: p(230, 444))
    b.addLine(to: p(134, 444))
    b.closePath()
    b.setFillColor(farbe(hell))
    b.fillPath()
    b.move(to: p(340, 640))
    b.addLine(to: p(446, 740))
    b.addLine(to: p(660, 498))
    b.setStrokeColor(farbe(grund))
    b.setLineWidth(76)
    b.strokePath()
    b.restoreGState()

    // Oryx-Kopf klein im Kreis
    b.saveGState()
    let s: CGFloat = 0.38
    b.translateBy(x: kreisMitte.x, y: kreisMitte.y + 4)
    b.scaleBy(x: s, y: s)
    b.translateBy(x: -512, y: -496)
    oryxKopf(b)
    b.restoreGState()
    return b.makeImage()!
}

func schreiben(_ bild: CGImage, groesse: Int, _ ziel: URL) {
    let klein = CGContext(data: nil, width: groesse, height: groesse, bitsPerComponent: 8, bytesPerRow: 0, space: raum,
                          bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
    klein.interpolationQuality = .high
    klein.draw(bild, in: CGRect(x: 0, y: 0, width: groesse, height: groesse))
    let datei = CGImageDestinationCreateWithURL(ziel as CFURL, UTType.png.identifier as CFString, 1, nil)!
    CGImageDestinationAddImage(datei, klein.makeImage()!, nil)
    guard CGImageDestinationFinalize(datei) else { fatalError("\(ziel.lastPathComponent) nicht geschrieben") }
}

let ordner = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let voll = symbol(), maskable = symbol(anteil: 0.74)
schreiben(voll, groesse: 1024, ordner.appendingPathComponent("icon-1024.png"))
schreiben(voll, groesse: 512, ordner.appendingPathComponent("icon-512.png"))
schreiben(voll, groesse: 192, ordner.appendingPathComponent("icon-192.png"))
schreiben(voll, groesse: 180, ordner.appendingPathComponent("apple-touch-icon.png"))
schreiben(maskable, groesse: 512, ordner.appendingPathComponent("icon-maskable-512.png"))

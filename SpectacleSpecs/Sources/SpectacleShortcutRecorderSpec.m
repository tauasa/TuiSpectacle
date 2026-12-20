#import <Cocoa/Cocoa.h>
#import <Expecta/Expecta.h>
#import <Specta/Specta.h>

#import "SpectacleShortcut.h"
#import "SpectacleShortcutRecorder.h"

static const NSInteger kCanvasWidth = 300;
static const NSInteger kCanvasHeight = 200;

static NSBitmapImageRep *drawRecorderInDirtyRect(SpectacleShortcutRecorder *recorder, NSRect dirtyRect)
{
  NSBitmapImageRep *canvas = [[NSBitmapImageRep alloc] initWithBitmapDataPlanes:NULL
                                                                     pixelsWide:kCanvasWidth
                                                                     pixelsHigh:kCanvasHeight
                                                                  bitsPerSample:8
                                                                samplesPerPixel:4
                                                                       hasAlpha:YES
                                                                       isPlanar:NO
                                                                 colorSpaceName:NSCalibratedRGBColorSpace
                                                                    bytesPerRow:0
                                                                   bitsPerPixel:0];
  [NSGraphicsContext saveGraphicsState];
  NSGraphicsContext.currentContext = [NSGraphicsContext graphicsContextWithBitmapImageRep:canvas];
  [recorder drawRect:dirtyRect];
  [NSGraphicsContext.currentContext flushGraphics];
  [NSGraphicsContext restoreGraphicsState];
  return canvas;
}

SpecBegin(SpectacleShortcutRecorder)
describe(@"SpectacleShortcutRecorder", ^{
  __block SpectacleShortcutRecorder *recorder;

  beforeEach(^{
    recorder = [[SpectacleShortcutRecorder alloc] initWithFrame:NSMakeRect(0.0f, 0.0f, 120.0f, 19.0f)];
    recorder.shortcut = [[SpectacleShortcut alloc] initWithShortcutName:@"MoveToCenter"
                                                     shortcutKeyBinding:@"option+command+c"];
  });

  // Since macOS 14 the rectangle passed to drawRect: can be larger than the view, or cover only part of it.
  it(@"should draw the same thing whatever the dirty rectangle is", ^{
    NSData *expected = drawRecorderInDirtyRect(recorder, recorder.bounds).TIFFRepresentation;
    NSData *larger = drawRecorderInDirtyRect(recorder, NSMakeRect(-50.0f, -50.0f, 350.0f, 250.0f)).TIFFRepresentation;
    NSData *smaller = drawRecorderInDirtyRect(recorder, NSMakeRect(100.0f, 0.0f, 20.0f, 19.0f)).TIFFRepresentation;
    expect([larger isEqualToData:expected]).to.beTruthy();
    expect([smaller isEqualToData:expected]).to.beTruthy();
  });

  it(@"should draw inside its bounds", ^{
    NSBitmapImageRep *canvas = drawRecorderInDirtyRect(recorder, NSMakeRect(-50.0f, -50.0f, 350.0f, 250.0f));
    // Bitmap rows are counted from the top, so the recorder is in the bottom left corner.
    expect([canvas colorAtX:60 y:kCanvasHeight - 4].alphaComponent).to.beGreaterThan(0.0f);
    expect([canvas colorAtX:200 y:kCanvasHeight - 10].alphaComponent).to.equal(0.0f);
    expect([canvas colorAtX:60 y:kCanvasHeight - 100].alphaComponent).to.equal(0.0f);
  });
});
SpecEnd

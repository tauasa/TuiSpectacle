# TuiSpectacle

Easily organize windows without using a mouse.

## A fork of Spectacle

TuiSpectacle is a fork of [Spectacle](https://github.com/eczarny/spectacle) by Eric Czarny, who no longer maintains the original. This fork keeps it building and running on current versions of macOS. The window actions and default keyboard shortcuts are the same.

What's different from the original:

- It needs macOS 13 or later, and runs on both Apple silicon and Intel Macs.
- It has its own name, bundle identifier and settings folder, so you can install it beside the original.
- It doesn't check for updates. To update, build the new version and replace the app.

TuiSpectacle isn't an official Spectacle release, and Eric Czarny doesn't support it. Please report problems with it [in this repository](https://github.com/tauasa/TuiSpectacle), not the original one.

The rest of this README comes from the original, so it mostly calls the app Spectacle. Unless it names an older version, it applies to TuiSpectacle too.

The original project's note says:

> **This project is not being actively maintained.** Unfortunately, after almost a decade of on-and-off development I can no longer dedicate the time needed to be a responsible maintainer of this project. Spectacle will remain available for download but please use at your own risk. The source code will continue to be free and open to anyone, so feel free to make Spectacle your own.
>
> Thanks to all the folks that have made Spectacle the first app they install a new Mac!
>
> _Spectacle users have recommended [Rectangle](https://github.com/rxhanson/Rectangle) as an open source alternative._

## Installing TuiSpectacle

TuiSpectacle isn't on the App Store, and Apple hasn't checked (_notarized_) it. The simplest way to use it is to build it on your own Mac, because macOS doesn't block apps you build yourself.

### Build it yourself

With a current version of Xcode installed, run these in the folder you cloned this repository into:

    $ xcodebuild -project Spectacle.xcodeproj -scheme Spectacle -configuration Release -derivedDataPath build build
    $ ditto build/Build/Products/Release/TuiSpectacle.app /Applications/TuiSpectacle.app

To replace an older copy, quit TuiSpectacle and delete it from your Applications folder before the second command.

### Open a copy you downloaded

macOS blocks a copy that was downloaded or sent to you, with a message that Apple can't check it for malicious software. Only continue if you trust where the copy came from. To allow it:

1. Move `TuiSpectacle.app` to your Applications folder and open it. When macOS blocks it, close the message without moving the app to the Trash.
2. Open **System Settings > Privacy & Security** and scroll down to **Security**.
3. Next to the message about TuiSpectacle, click **Open Anyway**. The button is there for about an hour after you try to open the app.
4. Confirm, and enter your password if macOS asks.

You do this once for each copy. A Mac managed by a company or school may not allow it. Apple explains more in [Open a Mac app from an unknown developer][9].

### Let it move your windows

The first time TuiSpectacle opens, it asks for accessibility access, which it needs to move windows. Turn it on in **System Settings > Privacy & Security > Accessibility**.

Expect to do this again each time you update or rebuild the app. TuiSpectacle has only a local signature, so macOS ties the permission to one exact build. The shortcuts then do nothing, even though TuiSpectacle still looks turned on in the list. Turning it off and on doesn't help. Quit TuiSpectacle, remove it from the list with the **&#8722;** button, then open the app and turn it on again.

Quit the original Spectacle before you use TuiSpectacle. They respond to the same keyboard shortcuts.

## System requirements

Spectacle requires macOS 13 or greater. Version 1.2 is the last to support OS X 10.9 through macOS 12, and [0.8.6][1] is the last to support Mac OS X 10.7. Folks wishing to stay on 10.7 should download [0.8.6][1]. Those looking for a version of Spectacle that supports 10.6 can still download [0.7][2].

## Keyboard Shortcuts

Spectacle makes use of several [keyboard shortcuts][3] that trigger specific _window actions_. A window action is nothing more than a command that tells Spectacle how to change the size and/or position of a particular window.

A keyboard shortcut consists of one or more modifier keys paired with a character key. The common modifier keys Spectacle takes advantage of are:

| Symbol    | Key         |
|:---------:|:-----------:|
|  &#8984;  | Command Key |
|  &#8963;  | Control Key |
|  &#8997;  | Option Key  |
|  &#8679;  | Shift Key   |

The default keyboard shortcuts can be changed at any time. Use new key combinations to trigger window actions, or clear particular keyboard shortcuts to disable window actions entirely.

### Basic window actions

To move a window to the center of the screen use the &#8997;&#8984;C keyboard shortcut. Centered windows will __not__ have their size altered. Maximize a window using the &#8997;&#8984;F shortcut.

Windows can be moved to a number of predefined regions of the screen:

- _Move to the left half_ &#8212; &#8997;&#8984;&#8592;
- _Move to the right half_ &#8212; &#8997;&#8984;&#8594;
- _Move to the top half_ &#8212; &#8997;&#8984;&#8593;
- _Move to the bottom half_ &#8212; &#8997;&#8984;&#8595;
<br /><br />
- _Move to the upper left_ &#8212; &#8963;&#8984;&#8592;
- _Move to the lower left_ &#8212; &#8963;&#8679;&#8984;&#8592;
- _Move to the upper right_ &#8212; &#8963;&#8984;&#8594;
- _Move to the lower right_ &#8212; &#8963;&#8679;&#8984;&#8594;

Windows may also be resized between thirds using any of the shortcuts above. For example, to have a window resized between 1/3 and 2/3 of the left region of the screen simply activate the *left half* &#8997;&#8984;&#8592; keyboard shortcut more than once. Each time the shortcut is activated Spectacle will move the window between 1/3, 2/3, and back to 1/2 of the left side of the screen. This feature also applies to the upper left, lower left, upper right, and lower right shortcuts.

Spectacle can also move windows between horizontal and vertical thirds of the screen. The &#8963;&#8997;&#8594; keyboard shortcut will move a window to the next third of the screen, starting with the horizontal third region on the left of the screen. &#8963;&#8997;&#8592; will move a window to the previous third of the screen.

Resizing a window is just as easy. To make a window a bit larger use the &#8963;&#8997;&#8679;&#8594; keyboard shortcut; &#8963;&#8997;&#8679;&#8592; can be used to make a window smaller. Spectacle will always attempt to maintain contact between the edges of a window and the edges of the screen when resizing.

### Multiple displays

The &#8963;&#8997;&#8984;&#8594; keyboard shortcut will move a window to the next available display. &#8963;&#8997;&#8984;&#8592; can be used to move a window to the previous display.

### Window action history

Spectacle remembers where every window was prior to executing a window action. To undo a window action use the &#8997;&#8984;Z keyboard shortcut. Use the &#8997;&#8679;&#8984;Z shortcut to redo the window action once again.

## Common Issues

### Spectacle is requesting access to use accessibility features

Apple's [OS X Accessibility Protocol][4] makes Spectacle possible. This protocol allows assistive applications to _drive the user interface of another application running in OS X_. In order to do its job Spectacle must be granted access to use these accessibility features. Instructions to do so will be displayed if Spectacle determines it does not have sufficient privileges.

### Spectacle does not resize a particular window as expected

OS X allows applications to place constraints on the size of its windows. This allows application developers to design their user interfaces without needing to worry about supporting every possible window dimension. In these cases Spectacle will not be able to resize those windows to fit into the exact dimensions intended by the shortcut used.

As an example suppose a display has a 2880x1800 resolution and a window is being resized to fit the left half of the display. If the window has specified a minimum allowable width of 1600 pixels Spectacle will not be able to resize the window to fit the expected 1440 pixels. The constraints placed on windows will always be respected despite leading to potentially unexpected results; in this example Spectacle will resize the window's width to 1600 pixels.

### Spectacle behaves strangely with Terminal windows

Terminal (and other terminal emulation applications like iTerm 2) place constraints on how windows are resized so entire rows and columns are always visible. This behavior works great since it guarantees no rows or columns are truncated. Unfortunately it does mean that Spectacle needs to do some extra work to make these windows fit.

To work around the limitations imposed on Terminal windows Spectacle will first try to resize a window to match the desired dimensions. If a window cannot be resized to fit Spectacle will immediately try to make the window a little smaller. This process is repeated until the window can be made to fit with its constraints still in place. The result is a window that is centered within the desired dimensions at the cost of a slightly jittery experience.

### Spectacle does not work with all applications

Most applications built with the Cocoa frameworks can be readily manipulated via the _OS X Accessibility Protocol_; allowing Spectacle to interact with nearly every window it encounters. Unfortunately this is not always the case. Spectacle will be unable to manipulate the windows of applications that build their user interfaces in unexpected ways.

## Building and running

Building Spectacle requires a current version of Xcode. Open the Xcode project:

    $ open Spectacle.xcodeproj

The first time the project is opened Xcode downloads [OCHamcrest][5] and [OCMockito][6], which are only used by the specs. After Xcode finishes loading the project press &#8984;R to run Spectacle, or &#8984;U to run the specs.

The app is `TuiSpectacle.app`, with the bundle identifier `org.tauasa.apps.TuiSpectacle`, and keeps its shortcuts in `~/Library/Application Support/TuiSpectacle`. Debug builds use `org.tauasa.apps.TuiSpectacle.debug` and `TuiSpectacle Debug`, so they don't change the settings of an installed copy. Run only one copy of TuiSpectacle or Spectacle at a time: they respond to the same keyboard shortcuts. Debug builds must also be granted access to accessibility features separately.

[Specta][7] (2.0.0) and [Expecta][8] (commit `fc2dd8b`) are no longer maintained, so their sources are included in the `Vendor` directory. Specta has two small changes, marked `for Spectacle`, so that current versions of Xcode report failures.

# License

Copyright (c) 2017 Eric Czarny.

Spectacle should be accompanied by a LICENSE file containing the license relevant to this distribution.

[1]: https://s3.amazonaws.com/spectacle/downloads/Spectacle+0.8.6.zip
[2]: https://s3.amazonaws.com/spectacle/downloads/Spectacle+0.7.zip
[3]: http://support.apple.com/kb/ht1343
[4]: https://developer.apple.com/library/mac/documentation/Accessibility/Conceptual/AccessibilityMacOSX/OSXAXmodel.html
[5]: https://github.com/hamcrest/OCHamcrest
[6]: https://github.com/jonreid/OCMockito
[7]: https://github.com/specta/specta
[8]: https://github.com/specta/expecta
[9]: https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac

# Outside

A small window full of static opens on your desktop. Something in it will not stay in.

![A crane made of static breaks out of a window](pictures/out.jpg)

About six and a half minutes long. Best in the evening, with the sound on and two or three ordinary windows open, not maximised.

**[Download Outside.exe](../../raw/main/Outside.exe)** and open it. There is nothing to install. The file is not signed, so Windows may warn you about an unknown publisher.

![She stands on the window at night while others cross the moon](pictures/moon.jpg)

## What it does to your computer

- It draws on two see-through sheets, one in front of your windows and one behind them. Clicks go straight through.
- It nudges your open windows by a few pixels and puts them back.
- Once, it borrows the mouse cursor. Move the mouse and it is yours again.
- It reads where your windows are, never what is in them. It saves nothing and sends nothing.
- <kbd>Esc</kbd> (after clicking its window) or the X ends it at any moment. <kbd>Space</kbd> holds everything still.
- **It begins with flickering static.** Leave it out if flickering pictures are a problem for you.

It runs on 64-bit Windows 10. Windows 11 should work too, but has not been tried. An older laptop with built-in Intel graphics is enough.

![A whale passes in front of the windows](pictures/whale.jpg)

## It listens

When it is over, the window stays open. You can write to it from PowerShell, in the folder where the file is:

```powershell
.\Outside.exe "say|hello in there" "come|" "snow|0.5"
```

| Words | What happens |
| --- | --- |
| `say\|some text` | the window says it |
| `come\|` `go\|` `bow\|` `call\|` | the crane returns, leaves, bows, calls |
| `flock\|` `whale\|` | the others pass by |
| `night\|1` `moon\|1` `snow\|0.5` `water\|1` | turns these on, `0` turns them off |
| `lantern\|` | she takes the cursor again |
| `tune\|` | the music |
| `wait\|3` | a pause, in seconds |
| `end\|` | closes the window |

## How it is made

- C# with Direct3D 11 and DirectComposition, called directly. No libraries, no pictures, no sound files: everything seen and heard is calculated.
- What is inside the window cannot be seen in any single picture. Each one is only noise, and shapes exist only while they move.
- The moon is the real one for the evening you watch it, with its phase, its tilt and roughly where it stands in your sky. The place is guessed from the region set in Windows.
- The music is *Gymnopédie No. 1* by Erik Satie (1888), played by a small synthesiser in the program.

## Build it yourself

Windows already contains the compiler:

```powershell
.\make.ps1 -App -Kind winexe
```

The result is `out\Outside.exe`. The program also carries its own source: `.\Outside.exe --source=some\folder` writes it out.

---

Made by Wafjer, December 2026.

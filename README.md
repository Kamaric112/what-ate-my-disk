# What ate my disk?

A small Windows app that shows what takes space on your drives, as a folder tree and a block map, and which folders grew or shrank between scans. Written in [Blood](https://github.com/anomalyco/blood).

![The window, showing a folder tree above a block map of three drives](docs/screenshot.png)

**[Download for Windows](https://github.com/Kamaric112/what-ate-my-disk/releases/latest/download/WhatAteMyDisk.exe)** (Windows 10 or 11, 64-bit). It is one file with nothing to install. It isn't signed, so Windows may warn you the first time: choose **More info**, then **Run anyway**.

It only reads folder sizes. It never changes or deletes your files, and it sends nothing over the internet.

## Using it

- **Scan all drives** (F5) measures every fixed drive. **Stop** (Escape) cancels.
- **What changed** compares the newest scan of each drive with the one before it.
- **What takes space** lists every folder with the total of everything inside it, above a block map where a bigger block is a bigger folder.
- Click a folder in the list to see what is inside. To show it in Explorer, right-click it or use its **Open** button.
- Click a block to go inside that folder, and **Up** (Backspace) to come back. Right-click a block to show it in Explorer.
- **Copy for agent** (Ctrl+C) copies a report of the drives on screen, ready to paste into a coding agent.

The last four scans of each drive are kept in `%LOCALAPPDATA%\diskdiff`.

The first scan is the starting point, so changes show up from the second scan on. There is also a command-line version, `diskdiff D:`, which you can build yourself.

## Good to know

- Folders under 1 MB are added up in one row, and changes under 10 MB are counted in the folder above them.
- A file with several hard links is counted once.
- Folders Windows keeps locked can't be measured. The copied report lists them.

## Building

Needs Blood 0.0.30 and LLVM 21. `b.ps1` runs Blood from `%LOCALAPPDATA%\Programs`; change its paths if yours are elsewhere.

```powershell
.\b.ps1 test
.\b.ps1 build diskwindow.main -o WhatAteMyDisk.exe
.\b.ps1 build diskdiff.main -o diskdiff.exe
```

The engine and command line are in the main folder, and the window is in `window/`.

## License

[MIT](LICENSE). The download also contains parts of Blood, whose licenses are in [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt).

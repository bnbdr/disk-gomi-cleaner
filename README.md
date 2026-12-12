# Disk Gomi Cleaner

See what fills your Mac's drives, as a zoomable map: the biggest folders and files take the most room, so
you can find what to clean up.

## Install

In Terminal:

```
curl -fsSL https://raw.githubusercontent.com/bnbdr/disk-gomi-cleaner/main/install.sh | bash
```

It downloads the newest release, puts **Disk Gomi Cleaner** in Applications (replacing an older copy) and
opens it. For a specific version: `... | VERSION=0.1.0 bash`. Read [install.sh](install.sh) first if you like.

## Download

Or get the latest **Disk-Gomi-Cleaner-*.zip** from [Releases](../../releases), unzip it and move
**Disk Gomi Cleaner** to Applications. It needs macOS 14 or later.

## Full Disk Access

On first launch the app asks for Full Disk Access, so it can measure everything on your drives. Turn it on in
System Settings › Privacy & Security › Full Disk Access. The app only reads sizes: it never opens, uploads or
changes your files.

## Unsigned builds

Releases marked **(unsigned)** aren't signed with Developer ID yet. Installed with the command above, they open
normally. Downloaded in a browser, macOS blocks them the first time: open
the app once, then go to System Settings › Privacy & Security and click **Open Anyway**. Or, in Terminal:

```
xattr -dr com.apple.quarantine "/Applications/Disk Gomi Cleaner.app"
```

---

This repository hosts releases only.

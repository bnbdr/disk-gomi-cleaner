# Disk Gomi Cleaner

See what fills your Mac's drives, as a zoomable map: the biggest folders and files take the most room, so
you can find what to clean up.

## Download

Get the latest **Disk-Gomi-Cleaner-*.zip** from [Releases](../../releases), unzip it and move
**Disk Gomi Cleaner** to Applications. It needs macOS 14 or later.

## Full Disk Access

On first launch the app asks for Full Disk Access, so it can measure everything on your drives. Turn it on in
System Settings › Privacy & Security › Full Disk Access. The app only reads sizes: it never opens, uploads or
changes your files.

## Unsigned builds

Releases marked **(unsigned)** aren't signed with Developer ID yet, so macOS blocks them the first time. Open
the app once, then go to System Settings › Privacy & Security and click **Open Anyway**. Or, in Terminal:

```
xattr -dr com.apple.quarantine "/Applications/Disk Gomi Cleaner.app"
```

---

This repository hosts releases only.

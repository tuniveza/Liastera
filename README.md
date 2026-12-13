# Liastera

Liastera is a small playlist-creation tool for [mpv](https://mpv.io/).\
Point it at a folder of videos and it will:

1. find the video files in the current directory,
2. sort them *naturally* by the numbers in their filenames,
3. write out a playlist file, and
4. immediately open that playlist in mpv.

A plain alphabetical sort gets this wrong.\
It puts `Episode 10` before `Episode 2`.\
Liastera puts `Episode 2` first.

It started as a Ruby script and was rewritten in Perl.\
It now runs from the Windows command prompt with just Perl.\
There is no separate interpreter to ship.

## Variants

| Folder | Script | Format | File types |
|---|---|---|---|
| [liastera-m3u8/](liastera-m3u8/) | [liastera-m3u8.pl](liastera-m3u8/liastera-m3u8.pl) | `.m3u8` (`#EXTM3U`) | `.webm`, `.mp4` |
| [liastera-txt/](liastera-txt/) | [liastera-txt.pl](liastera-txt/liastera-txt.pl) | `.txt` | `.webm`, `.mp4`, `.mkv` |

The `.txt` playlist has one path per line.\
Both scripts work the same way.\
Pick the playlist format your player expects.\
Or pick the variant that covers your file types.

[liastera-bat/](liastera-bat/) holds older batch launchers for Windows.\
They are `pm.bat` and `pt.bat`.\
They are from before the Perl rewrite, kept for reference.\
They predate the current scripts and aren't required.\
See the note in that folder.

## Requirements

- **Perl**: Strawberry Perl on Windows.\
  On Linux or macOS, the system Perl works.
- **mpv** on your `PATH`.\
  The script hands the finished playlist straight to it.

## Usage

1. Copy your variant's script into your video folder.\
   For example, copy `liastera-m3u8.pl`.
2. Run it from that folder:
   ```
   perl liastera-m3u8.pl
   ```
3. When asked, type a name for the playlist.\
   The script writes `<name>.m3u8` (or `<name>.txt`).\
   It lists the sorted files it found.\
   Then it opens the playlist in mpv by itself.

## Notes

- Sorting takes every run of digits in each filename.\
  It compares them group by group.\
  So filenames can mix any text with numbers.\
  They still sort in the order you'd expect.
- Only files in the *current* directory are picked up.\
  The scripts don't look into subfolders.

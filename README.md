# Liastera

Liastera is a small playlist-creation tool for [mpv](https://mpv.io/). Point it at a
folder of videos and it will:

1. find the video files in the current directory,
2. sort them *naturally* by the numbers in their filenames (so `Episode 2` plays
   before `Episode 10`, unlike a plain alphabetical sort),
3. write out a playlist file, and
4. immediately open that playlist in mpv.

It started as a Ruby script and was rewritten in Perl so it only needs Perl
installed to run from the Windows command prompt (no separate interpreter to
ship).

## Variants

| Folder | Script | Playlist format | Matched file types |
|---|---|---|---|
| [liastera-m3u8/](liastera-m3u8/) | [liastera-m3u8.pl](liastera-m3u8/liastera-m3u8.pl) | `.m3u8` (`#EXTM3U`) | `.webm`, `.mp4` |
| [liastera-txt/](liastera-txt/) | [liastera-txt.pl](liastera-txt/liastera-txt.pl) | `.txt` (one path per line) | `.webm`, `.mp4`, `.mkv` |

Both scripts work the same way — pick whichever playlist format your player
setup expects, or whichever variant covers the file types you have.

[liastera-bat/](liastera-bat/) contains older Windows batch launchers (`pm.bat`,
`pt.bat`) from before the Perl rewrite. They're kept for reference but predate
the current scripts and aren't required — see the note in that folder.

## Requirements

- **Perl** — Strawberry Perl on Windows, or the system Perl on Linux/macOS.
- **mpv** on your `PATH` — the script hands the finished playlist straight to it.

## Usage

1. Copy the script for the variant you want (e.g. `liastera-m3u8.pl`) into the
   folder containing your video files.
2. Run it from that folder:
   ```
   perl liastera-m3u8.pl
   ```
3. When prompted, type a name for the playlist. The script writes
   `<name>.m3u8` (or `<name>.txt`), lists the sorted files it found, and opens
   the playlist in mpv automatically.

## Notes

- Sorting works by extracting every run of digits in each filename and
  comparing them group by group, so filenames can mix arbitrary text with
  numbers and still sort in the order you'd expect.
- Only files in the *current* directory are picked up — the scripts don't
  recurse into subfolders.

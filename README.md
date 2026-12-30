
This repository contains docker and a makefile to help automating converting chordpro files into PDFs.

Chordpro is available at: https://chordpro.org/

To use these build files for your own songs, copy `Makefile`, `Dockerfile` and `compose.yaml` into a folder alongside your `*.chordpro;*.cho;*.chordpro.txt` files, then run `make`. ChordPro runs inside Docker, so you need Docker installed but not ChordPro itself. Any change to a song, list or layout file rebuilds the PDFs that depend on it.

The makefiles support source files with these suffixes:
* *.chordpro
* *.cho
* *.chordpro.txt (added mostly so google drive can preview the txt files)

Every song builds its own PDF: `My-Song.chordpro.txt` becomes `My-Song.pdf`. ChordPro uses its built-in defaults when neither shared layout exists. If present, `base-layout.json` applies first, then `layout.json`. When both files set the same option, the later file wins.


To build a songbook, create a list file that names one song file per line, in order. Lines starting with `#` are skipped, so you can leave a song out without deleting its line. A list named `aa_songbook1.list` builds `aa_songbook1.pdf`. The `aa_` prefix only sorts the songbook to the top of the folder in Google Drive or Windows Explorer. It's optional, and the Makefile removes it to get the songbook's name, `songbook1`, which it uses to find that songbook's own files.


For `songbook1`, ChordPro uses these files, in this order. Each one overrides settings from the files before it:


1. `base-layout.json` (optional): the shared style for every PDF in the folder, including fonts, spacing, chord diagrams, page footers and the default contents pages.
2. `layout.json` (optional): settings for the whole folder, typically the cover title, subtitle and copyright.
3. `songbook1-layout.json` (required): settings for this songbook alone, such as its own cover text and contents pages.
4. `songbook1-title-page.chordpro.txt` (optional): the cover and table-of-contents pages. It's used only if `songbook1-layout.json` names it in its `"template"` setting. It's never built as a separate song. If this file doesn't exist, the songbook gets a plain "Songbook" title instead.
5. `aa_songbook1.list`: the songs to include and their order.


A second songbook works the same way. `aa_songbook2.list` uses `songbook2-layout.json` and, optionally, `songbook2-title-page.chordpro.txt`, on top of the same `base-layout.json` and `layout.json`.

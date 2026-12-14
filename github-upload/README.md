# Rakzintosh: a Secret Santa gift website

A joke retro computer ("Rakzintosh") made as a Secret Santa gift. It boots like an old Mac, asks a login riddle, then opens a hopelessly cluttered desktop full of joke files. Four hidden challenges each reveal one digit of the code for a real padlock on the gift box. On a phone it turns into an iPhone-style home screen instead.

## Files
- `index.html`: the complete site in ONE file, with every image embedded. Download it and open it in a browser.
  - `?desk` skips the boot.
  - `?phone` forces the phone version.
- `index_source_code.html`: the same site without the embedded images. It's much smaller and easier to read when reviewing the code (images load from an `assets/` folder that isn't included here).

## The four challenges (spoilers)
1. AI homework question → digit shown as a fret in a guitar tab
2. Fix the one wrong note in a riff tab (`riffs_to_practice`)
3. Find cow #1337 in the cow flood (the crash log names it)
4. Crack the license key of `skeet_loader.exe` in DevTools (reverse engineering)

The digits are placeholders and are stored scrambled.

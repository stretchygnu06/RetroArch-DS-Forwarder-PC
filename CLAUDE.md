# CLAUDE.md — RetroArch/DS Forwarder PC

Context for Claude Code. Personal notes (local paths, pending work, the
user's console) live in `CLAUDE.local.md`, which is not committed.

## What this is

Two Windows tools that build 3DS HOME Menu forwarders (CIAs) for games on
the SD card:

- **RetroArch Forwarder PC** (`pc/RetroArchForwarderPC.ps1`): the CIA starts
  RetroArch's `.3dsx` core with the ROM, through Luma's `hb:ldr`.
- **DS Forwarder PC** (`pc/DSForwarderPC.ps1`): the CIA writes
  `sd:/_nds/ntr-forwarder/path.txt` and jumps to YANBF's `bootstrap.cia`
  (title `0004800546574452`), which starts nds-bootstrap.

Both GUIs drive `fwdgen-pc.exe` (`pc/fwdgen_pc.c` + `source/`), which patches
`template/template.cia` or `template/template-ds.cia`. README.md explains the
CIA layout, hashes, banner, sound and ID safety in detail.

Fork of Fadgiras/RetroArchForwarder3DS. GitHub: stretchygnu06/RetroArch-DS-Forwarder-PC.
PRs and pushes go to this fork, never to Fadgiras.

## Layout

| Path | What |
| --- | --- |
| `pc/*.ps1`, `pc/*.bat` | WinForms GUIs (PowerShell 5.1) |
| `pc/FwdArt.cs` | Image helpers shared by both GUIs (`Add-Type -Path`) |
| `pc/Lang.ps1` | English texts: `T()` translates Spanish UI text |
| `pc/fwdgen_pc.c` | CLI: `tid`, `build`, `reserve`, `ndsinfo`, `ds` |
| `source/` | CIA patching, SHA-256, icon/banner/CWAV, NDS icon, ID allocation |
| `stub/source/main.c` | RetroArch forwarder program (3DS) |
| `stub/ds/main.c` | DS forwarder program (3DS) |
| `template/*.cia` | Templates the stubs are injected into |
| `host/` | Host-side tests (byte-for-byte against references) |
| `tools/` | `inject_stub.py`, `grow_banner.py` |
| `docs/screenshots/` | README pictures |
| `.github/workflows/build.yml` | Tests, builds the Windows zip, releases on tag `v*` |

## Rules that matter

- **PowerShell 5.1**: `.ps1` files must be **ASCII only, no BOM, CRLF**. No
  accents in the source: write `Espa` + `[char]0xF1` + `ol` and the like.
  Check with a parse (`[System.Management.Automation.Language.Parser]::ParseFile`).
- **Every UI string goes through `T (...)`**. The source text is Spanish;
  `Lang.ps1` maps it to English with exact keys (`$script:EnText`), regex
  patterns (`$script:EnPatterns`, for text with numbers or names) and words
  (`$script:EnWords`). Format templates are translated before `-f`, so the
  template itself needs a key. After adding UI text, test it with
  `$script:Lang = 'en'; T '...'`.
- A function that returns a HashSet must use `return ,$set` (or PowerShell
  unrolls it, and an empty one becomes `$null`).
- **Title IDs**: the unique ID range is `0xFF000-0xFFFFF`. Never reuse an ID
  of another installed title. `sdmc:/forwarders/registry.txt` (`TID|sdmc:/path`,
  last line wins) is shared by both tools; versions in
  `sdmc:/forwarders/versions.txt` start at 2048 (2.0.0). DS ids imported from
  YANBF: unique id = `0xFF400 + index + 1`.
- **Stub size**: `.code` must fit the template's room. No `printf`/`snprintf`
  in the stubs; keep unused fields alive with a volatile read.
- **gpsp is the default `.gba` core** (`Cores = @('gpsp', 'mgba', 'vba_next')`).
  mGBA was tried first and is too slow on 3DS.
- **Never commit** `settings.json`, `settings-ds.json`, `steamgriddb_key.txt`
  (SteamGridDB API key) or copyrighted WAVs (`ps1.wav`, `gba.wav`,
  `dsboot.wav`).
- Deleting the user's files needs their OK.
- Template exheader: 64 MB legacy mode, no New 3DS flags, so the forwarders
  work on Old 3DS / 2DS too. Keep it that way.

## Building

On Windows with Git Bash (or WSL):

```
pip install ziglang
sh pc/build.sh          # -> pc/fwdgen-pc.exe (cross-compiled with zig)
```

Stubs (only when `stub/` changes): needs devkitARM + libctru
(`DEVKITPRO` set, e.g. the `devkitpro/devkitarm` Docker image):

```
sh stub/build.sh        # rebuilds template/template.cia and template/template-ds.cia
```

## Tests

`host/test_*.c` compile with any C compiler (`gcc`, or `python -m ziglang cc`
on Windows). The CI runs them all; see README "Tests" and
`.github/workflows/build.yml`. A fake SD card for CLI tests needs
`Nintendo 3DS/<32 hex>/<32 hex>/title/00040000/<id>` folders.

## Releases

Push a tag `v*` on `master`; the workflow zips
`RetroArch DS Forwarder PC/` as `RetroArch-DS-Forwarder-PC.zip` and creates
the release with generated notes. Then replace the notes with real ones
(`gh release edit vX.Y.Z --notes-file notes.md`).

## Language

The user is Spanish-speaking: answer in Spanish. Code comments, commits, the
README and release notes are in English.

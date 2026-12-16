# RetroArch/DS Forwarder PC

Two small Windows tools that turn games on your 3DS SD card into **HOME Menu
icons**. Pick a game, choose its artwork, press *Build CIA*, install the CIA with
FBI, and the game starts straight from the HOME Menu, with its own icon, banner
and sound.

- **RetroArch Forwarder PC**: any game a RetroArch core plays (PlayStation,
  SNES, GBA, Game Boy, NES, Genesis...). It opens in **your installed
  RetroArch**, with your settings, overrides and saves.
- **DS Forwarder PC**: Nintendo DS games, through nds-bootstrap.

The game stays where it is on the SD card: the forwarder is a small CIA that
only starts it. Both tools run in English or Spanish, and work for every 3DS
and 2DS, Old and New.

> Fork of [Fadgiras/RetroArchForwarder3DS](https://github.com/Fadgiras/RetroArchForwarder3DS).
> The forwarders are made on the PC instead of on the console, with safe title
> IDs, SteamGridDB and libretro artwork, a live preview, banner sounds and
> whole folders at once.

| RetroArch Forwarder PC | DS Forwarder PC |
| --- | --- |
| ![RetroArch Forwarder PC](docs/screenshots/retroarch.png) | ![DS Forwarder PC](docs/screenshots/ds.png) |

*Several games...* builds a whole folder, with one row per game:

![Several games](docs/screenshots/batch.png)

## Installation

Four parts. Parts 1 and 2 are for everybody; then do part 3, part 4
or both, depending on the games you want icons for. Each part is done once.

### 1. On the PC

1. Windows 10 or 11 (PowerShell 5.1 comes with it). Nothing to install.
2. Download `RetroArch-DS-Forwarder-PC.zip` from the
   [latest release](../../releases/latest) and unzip it anywhere (the
   Desktop is fine). If Windows blocks the files, right-click the zip >
   *Properties* > tick *Unblock* > *OK*, and unzip it again.
3. Put the console's SD card in the PC (or mount it over FTP as a drive).
4. Optional: a free [SteamGridDB](https://www.steamgriddb.com) API key, for
   logos, backgrounds and icons
   ([get it here](https://www.steamgriddb.com/profile/preferences/api)). Paste it
   in the *API key* box of the window. Without one, the libretro box art and
   title screens are used.

### 2. On the console: custom firmware

The 3DS (or 2DS) needs **Luma3DS** and **FBI**, the CIA installer. If it
does not have them yet, follow [3ds.hacks.guide](https://3ds.hacks.guide):
it is free, works on every model and firmware, and ends with FBI and
**Universal-Updater** installed, which the steps below use.

### 3. For RetroArch games

1. **RetroArch**, from the [libretro buildbot](https://buildbot.libretro.com/stable/)
   (*nintendo/3ds*): `RetroArch_3dsx.7z` (copy its contents to the root of
   the SD card) or `RetroArch_cia.7z`.
2. **The cores as `.3dsx`**, in `sdmc:/retroarch/cores/` (or `sdmc:/3ds/`).
   The 3DSX build of RetroArch already has them. If you installed RetroArch
   as a CIA, its cores are `.cia` only: download `RetroArch_3dsx.7z` for the
   **same version** from the
   [libretro buildbot](https://buildbot.libretro.com/stable/) and copy its
   `retroarch/cores/*.3dsx` files to `sdmc:/retroarch/cores/`. Or skip this:
   when a game's core is missing as a `.3dsx`, RetroArch Forwarder PC offers
   to download that one core (about 3 MB) and puts it on the SD card.
3. **The Homebrew Launcher title** (`000400000D921E00`), which the forwarder
   uses to start the core: download
   [`hblauncher_loader_v1.3.zip`](https://github.com/yellows8/hblauncher_loader/releases/download/v1.3/hblauncher_loader_v1.3.zip),
   copy the `hblauncher_loader.cia` inside it to the SD card and install it
   with FBI. Without it, the forwarder stops with *Check that Luma3DS is
   running and the Homebrew Launcher is installed*.
4. Your **games** anywhere on the SD card, for example
   `sdmc:/retroarch/downloads/SNES/`.

### 4. For DS games

DS forwarders need two things on the console, see
[below](#setting-up-the-console-for-ds-games) for what they are and how to
check them:

- **`bootstrap.cia`** from [YANBF](https://github.com/YANBForwarder/YANBF/releases/latest),
  installed.
- **The DS Game Forwarder pack** from
  [NTR_Forwarder](https://github.com/RocketRobz/NTR_Forwarder/releases/latest),
  extracted to the SD card.

**The easy way** (Universal-Updater, needs Wi-Fi): open Universal-Updater,
search for **YANBF**, select it and download the **YANBF forwarder pack**
entry. That one entry downloads and installs `bootstrap.cia`, extracts the
forwarder pack to the SD card and adds the anti-piracy and widescreen
patches. Nothing else to do.

Then put your `.nds` games anywhere on the SD card, for example
`sdmc:/Nintendo DS Roms/`. Nothing of YANBF or nds-bootstrap is needed on
the PC.

## Using RetroArch Forwarder PC

1. Put the SD card in the PC and double-click **`RetroArch Forwarder PC.bat`**.
   The SD card is found by itself (*SD*), and the cores on it fill the *Core*
   list.
2. Click **Choose game...** and pick the game **on the SD card**. For
   multi-disc games pick the `.m3u`. The core is chosen from the file
   extension (`.gba` gpsp, `.sfc` snes9x2005_plus, `.gb` gambatte...); change
   it if you want another one.
3. Check the **Name** (it comes from the file name) and the **Publisher** (the
   platform, such as *PlayStation*). *Title ID* shows the ID the forwarder will
   get and why: a free one, or the update of this game's forwarder.
4. Choose the **artwork**:
   - With an **API key**, the game is searched on SteamGridDB: click a logo, a
     background (*Heroes*) and an icon. The first of each can be picked by
     itself.
   - Or use your own pictures: **Local logo...**, **Local background...** and
     **Icon...**.
   - Or check **Icon: libretro box art** and/or **Banner: libretro box art**.
   - **Transparent banner** keeps only the logo, over the HOME Menu.

   The preview shows the icon and the banner as they will look.
5. Optional: a **Sound** for the banner. It is kept per system: a WAV chosen
   for one PlayStation game is used for every PlayStation game. Until you
   choose one, the icon is silent.
6. Click **Build CIA**. It is saved in the *Output* folder (`<SD>\cias\` by
   default, by platform or all together).
7. On the console, install the CIA with **FBI**. The icon appears on the HOME
   Menu.

To change a forwarder later, build its game again and install the new CIA over
the old one: it keeps its ID, and the HOME Menu refreshes the icon.

## Using DS Forwarder PC

1. Set up the console once (see [below](#setting-up-the-console-for-ds-games)).
2. Put the SD card in the PC and double-click **`DS Forwarder PC.bat`**.
3. Click **Choose game...** and pick a `.nds` **on the SD card**. The name
   comes from the ROM; the icon is the game's own DS icon.
4. Choose the banner artwork as in RetroArch Forwarder PC (SteamGridDB, local
   pictures, libretro box art or a transparent banner).
5. **Sound**: the DS boot sound if you have it, another WAV (**Choose...**) or
   none.
6. Click **Build CIA** and install it with **FBI**.

If you made DS forwarders before with YANBF, they keep their IDs: click
**Import...** next to *YANBF IDs* and choose the YANBF folder that has
`ids_anteriores.txt` (it is done by itself when that folder is next to this
one). The new CIA then installs over the old forwarder.

Per-game options such as widescreen are in the forwarder pack's own menu:
hold **Y** while the game starts.

### Setting up the console for DS games

DS forwarders need two things besides the CIAs:

- **`bootstrap.cia`** (from YANBF, title ID `0004800546574452`): a 3DS
  program cannot put the console in DS mode by itself; only a DSi-mode title
  can. The forwarder writes the game's path to
  `sd:/_nds/ntr-forwarder/path.txt` and jumps to this one.
- **The DS Game Forwarder pack** (from NTR_Forwarder): the launcher and the
  copy of nds-bootstrap that `bootstrap.cia` starts. Having nds-bootstrap
  through TWiLight Menu++ is **not** enough: forwarders use their own copy,
  in `sd:/_nds/ntr-forwarder/`.

**The easy way**, with [Universal-Updater](https://db.universal-team.net/3ds/universal-updater)
(installed by 3ds.hacks.guide; the console needs Wi-Fi):

1. Open Universal-Updater and search for **YANBF**.
2. Select it, open the download list and pick **YANBF forwarder pack**.
   It downloads `bootstrap.cia` and **installs it by itself**, extracts the
   forwarder pack to the root of the SD card and adds `apfix.pck` and
   `widescreen.pck` to `sd:/_nds/ntr-forwarder/`.

(The *DS Forwarder Packs* entry has the pack only, without `bootstrap.cia`:
use it to update nds-bootstrap later.)

**By hand**, from the PC (you need [7-Zip](https://www.7-zip.org) to open
the `.7z`):

1. Download [`bootstrap.cia`](https://github.com/YANBForwarder/YANBF/releases/latest/download/bootstrap.cia)
   and [`DS.Game.Forwarder.pack.nds-bootstrap.7z`](https://github.com/RocketRobz/NTR_Forwarder/releases/latest/download/DS.Game.Forwarder.pack.nds-bootstrap.7z).
2. Open the `.7z` and copy what is **inside** its `for SD Card root` folder
   (the `_nds` folder) to the root of the SD card. Let it merge with an
   `_nds` folder that is already there.
3. Optional, for anti-piracy fixes and widescreen: download
   [`apfix.pck`](https://github.com/taserbolt/APFix-and-Widescreen-TWL/raw/main/apfix.pck)
   and [`widescreen.pck`](https://github.com/taserbolt/APFix-and-Widescreen-TWL/raw/main/widescreen.pck)
   into `sd:/_nds/ntr-forwarder/`.
4. Copy `bootstrap.cia` to the SD card, put the card back in the console,
   open FBI, go to *SD*, select `bootstrap.cia` and choose *Install CIA*. The
   file can be deleted afterwards.

**Check that it is ready.** On the SD card there must be:

| File | Comes from |
| --- | --- |
| `sd:/_nds/ntr-forwarder/sdcard.nds` | the forwarder pack |
| `sd:/_nds/nds-bootstrap-release.nds` | the forwarder pack |
| `sd:/_nds/ntr_forwarder.ini` | the forwarder pack |

and `bootstrap.cia` must show in FBI under *Titles* (title ID
`0004800546574452`). If a forwarder says `bootstrap.cia` is missing, it is
not installed; if it says `sdcard.nds not found`, the forwarder pack is
missing or was extracted one folder too deep (`sd:/for SD Card root/_nds/`
instead of `sd:/_nds/`).

To update nds-bootstrap for the forwarders, extract a newer forwarder pack
over the old one (or download *DS Forwarder Packs* again in
Universal-Updater).

## Several games at once

Both tools have **Several games...**: choose a folder of the SD card
(*Subfolders* to include the ones inside) and every game in it is listed.

- **Build CIAs** builds all the checked games, each with the first SteamGridDB
  logo, background and icon, your local pictures first, and the libretro title
  screen when there is nothing else.
- **Review one by one** opens each game in the main window instead, with its
  pictures already chosen, so you can change them before building it; *Build
  the rest (auto)* finishes the others without stopping.
- Games that already have a forwarder start unchecked. Double-click a game to
  open it in the main window.
- RetroArch: a `.m3u` stands for the discs it lists, and multi-disc games
  without one get it written. One folder can mix systems: each game gets the
  core of its extension.

## Tips

- **Local pictures** win over SteamGridDB when their name matches the game:
  `logos\<game>.png`, `covers\<game>.png|jpg` (background) and
  `icons\<game>.png`, next to the `.bat` files.
- **Sounds** are WAV (PCM, 8 or 16 bit, mono or stereo); longer than 3 seconds
  is cut.
- **Moving or renaming** a game or a core breaks its forwarder until it is
  built again. Updating a core under the same name needs nothing.
- On an **Old 3DS**, PlayStation and heavier GBA or SNES games may not reach
  full speed: that depends on the emulator, not on the forwarder.
- The API key is kept in `settings.json`, next to the scripts, in plain text.
  Problems are written to `log.txt` (`log-ds.txt` for DS).
- **F12** saves a picture of the window to `screenshots\`.
- The language is chosen in the list next to the SD card; the first time it
  follows Windows.

---

# Technical details

Everything below is for the curious and for developers: you do not need it to
use the tools.

## What is in the zip

- `RetroArch Forwarder PC.bat` and `RetroArchForwarderPC.ps1`;
  `DS Forwarder PC.bat` and `DSForwarderPC.ps1`
- `FwdArt.cs`, the image code both windows share, and `Lang.ps1`, their
  English texts
- `fwdgen-pc.exe`, the command line that builds the CIAs
- `template.cia` (RetroArch) and `template-ds.cia` (DS)
- `README.txt` (English) and `LEEME.txt` (Spanish), short guides

## How the cores are chosen

The core follows the file extension, among the `.3dsx` cores on the card:
`.gb`/`.gbc` gambatte, `.gba` gpsp, `.nes` nestopia, `.sfc`/`.smc`
snes9x2005_plus, `.a26` stella2014, and so on, falling back to the next
installed core for that system. A `.zip` is judged by the ROM inside.
Extensions that say nothing (`.bin`, `.7z`) keep the core chosen by hand. The
extension also picks the libretro thumbnail folder, so a `.gb` game looks in
*Game Boy*, not *Game Boy Color*.

| System | Extensions | Cores, best first |
| --- | --- | --- |
| PlayStation | `.chd` `.cue` `.pbp` `.iso` `.m3u`... | pcsx_rearmed |
| Game Boy / Color | `.gb` `.gbc` | gambatte, gearboy, tgbdual, mgba |
| Game Boy Advance | `.gba` | gpsp, mgba, vba_next |
| NES / Famicom Disk System | `.nes` `.unf` `.fds` | nestopia, fceumm, quicknes |
| Super Nintendo | `.sfc` `.smc` | snes9x2005_plus, snes9x2005, snes9x2002, snes9x2010, snes9x |
| Virtual Boy | `.vb` | mednafen_vb |
| Pokemon Mini | `.min` | pokemini |
| Mega Drive / Genesis, 32X | `.md` `.gen` `.smd`, `.32x` | picodrive, genesis_plus_gx |
| Master System, Game Gear, SG-1000 | `.sms`, `.gg`, `.sg` | genesis_plus_gx, gearsystem, smsplus, picodrive |
| PC Engine / TurboGrafx-16 | `.pce` | mednafen_pce_fast, geargrafx |
| Neo Geo Pocket / Color | `.ngp` `.ngc` | mednafen_ngp, race |
| WonderSwan / Color | `.ws` `.wsc` | mednafen_wswan |
| Atari 2600 / 5200 / 7800 | `.a26`, `.a52`, `.a78` | stella2014, a5200 (atari800), prosystem |
| Atari 8-bit | `.atr` `.xex` `.xfd` | atari800 |
| Atari Lynx | `.lnx` | handy, gearlynx |
| ColecoVision | `.col` | gearcoleco, bluemsx |
| Intellivision | `.int` | freeintv |
| Vectrex | `.vec` | vecx |
| MSX / MSX2 | `.mx1` `.mx2` | bluemsx, fmsx |
| ZX Spectrum | `.tzx` `.z80` | fuse |
| Commodore 64 | `.d64` `.t64` | vice_x64, vice_x64sc, frodo |
| Amstrad CPC | `.cdt` | cap32 |
| Doom | `.wad` | prboom |

Any other `.3dsx` core on the card works too: choose it by hand in *Core*
and pick the game with *All files*. Arcade (MAME, FBNeo) is not picked by
itself, since its `.zip` files do not say which core they are for. Some
cores need BIOS files in `sdmc:/retroarch/system/` (Intellivision
`exec.bin` and `grom.bin`, Atari 5200 `5200.rom`, Doom `prboom.wad`): see
each core's page in the [libretro docs](https://docs.libretro.com/).

libretro images come from the
[libretro-thumbnails](https://github.com/libretro-thumbnails) repositories on
GitHub, following their renamed-game symlinks, with thumbnails.libretro.com as
the fallback.

Why `.3dsx` and not `.cia` cores: RetroArch's CIA build receives the game
from the forwarder but never loads it (see
[How the forwarder launches the game](#how-the-forwarder-launches-the-game)).
Settings, saves and overrides are shared, since both builds use
`sdmc:/retroarch/`.

When no core for a game's extension is on the card, the tool says so (and
whether only the `.cia` is there) and offers to download it: the nightly
`<core>_libretro.3dsx.zip` from
`buildbot.libretro.com/nightly/nintendo/3ds/latest/3dsx/`, unzipped into
`sdmc:/retroarch/cores/`. *Several games* asks once for all the missing ones
and leaves those games unchecked if you say no. Only nightly builds come one
core per zip; the stable ones come all together in a 117 MB `.7z` that
Windows cannot open. Cores from the archive matching the RetroArch you run
are still the safest choice: mixing a recent core with older assets can
leave the bottom screen mislabelled.

### fwdgen-pc.exe, the command line

`fwdgen-pc.exe` is the command line the GUI drives, built from `pc/` and
`source/`. Build it with [zig](https://ziglang.org) (`pip install ziglang`):

```
sh pc/build.sh
```

or take `RetroArch-DS-Forwarder-PC.zip` from the releases, or the `fwdgen-pc`
artifact of the *build* workflow, which bundle it with the GUI, the guide and
`template.cia`.

It can be used on its own:

```
fwdgen-pc tid   --sd E: --rom "sdmc:/roms/psx/Game.chd"
fwdgen-pc build --sd E: --template template.cia --rom "sdmc:/roms/psx/Game.chd" ^
                --core "sdmc:/retroarch/cores/pcsx_rearmed_libretro.3dsx" ^
                --name "Game" --tid 000400000FF1C100 --icon icon.png ^
                --banner banner.png [--transparent] [--sound jingle.wav] --out Game.cia
```

`tid` prints the id the game would get; `build` refuses an id that belongs
to another title, then records it in the registry.

## How the DS forwarder works

Its forwarder is `template/template-ds.cia`, whose program (`stub/ds/main.c`)
does what [YANBF](https://github.com/YANBForwarder/YANBF)'s forwarder does: it
writes the game's path where the forwarder pack reads it
(`sd:/_nds/ntr-forwarder/path.txt`) and jumps to `bootstrap.cia`. The CIA is
built like a RetroArch one, by `fwdgen-pc build` patching the template: nothing
of YANBF is needed on the PC.

The icon is taken from the ROM exactly as YANBF takes it (`--nds-icon`): the
DS icon, or the first frame of the DSi animated one when its checksum holds,
on white, scaled to 48x48 with Pillow's bilinear filter. `host/test_ndsicon`
checks it byte for byte against YANBF's Python code.

Title ids go to the same registry as the RetroArch forwarders
(`sdmc:/forwarders/registry.txt`), so the two windows never give one id to
two games. Forwarders made before with YANBF keep theirs: its
`ids_anteriores.txt` is imported once (*Import...*), the ids of the games
found on the card are reserved in the registry (`fwdgen-pc reserve`), and the
first new CIA takes the installed forwarder over (`build --adopt`). Versions
start at 2.0.0, above YANBF's 1.6.3, and go up with each build.

## How the forwarder launches the game

**Not** through the APT deliver argument. RetroArch does receive it but never
acts on it — its own *Restart RetroArch* loses the loaded content the same way,
on 1.9.14 as on 1.22.2. That is a RetroArch defect, not something a forwarder
can work around.

So the forwarder calls Luma3DS's **`hb:ldr`**, the very service that makes the
Homebrew Launcher CIA work. It sets the target (the core `.3dsx`) and the
arguments (`argv[0]` the core, `argv[1]` the ROM), then chainloads the Homebrew
Launcher title `000400000D921E00`. Luma's loader recognises that title id and
loads the `.3dsx` with those arguments — the 3dsx loader argv channel, which
does work.

Before that it points `sdmc:/retroarch/retroarch-salamander.cfg` at the same
core (its `.cia` when installed, the `.3dsx` otherwise). RetroArch on 3DS is a
static build: it ignores `-L` and learns which core it is only from that file,
which holds the last core opened from RetroArch's own menu. Without this step a
PlayStation game started after a session in Stella shows as
"Game - Atari 2600" and lands in the history under the wrong core.

## How the CIA is built

Every forwarder starts from `template/template.cia`, and only fixed-size
fields are rewritten, so nothing downstream in the file ever moves:

| Field | Marker / location |
| --- | --- |
| ROM path | `FWD0ROM!` in `.code`, 256 reserved bytes |
| Core path | `FWD0CRE!` in `.code`, 256 reserved bytes |
| SMDH titles and icon | `icon` section, always 14016 bytes |
| Banner | `banner` section, oversized to 512 KB on purpose |
| Title id and version | NCCH header, ExHeader, TMD and ticket |

The whole hash chain is then recomputed, leaf to root:

```
sha256(.code)            -> ExeFS header, slots stored in reverse order
sha256(ExeFS header)     -> NCCH 0x1C0
sha256(ExHeader)         -> NCCH 0x160
sha256(NCCH content)     -> TMD content chunk record
sha256(chunk record)     -> TMD info record
sha256(64 info records)  -> TMD 0xA4
```

The RSA signature is not recomputed: custom firmware does not check it.

`.code` is left uncompressed (`EnableCompress: false` in the RSF) so the path
fields can be rewritten in place.

### Banner format

A banner is a **CBMD**: a header pointing at an LZ11-compressed CGFX (offset at
`0x08`) and at the audio (offset at `0x84`). The CGFX ends with the texture:
**256x128 in RGBA4444**, tiled in 8x8 blocks whose pixels follow a Morton
order — the same tiling as icons, which are RGB565.

`fwdgen-pc` inflates the CGFX, swaps the texture (alpha kept for a
transparent banner), recompresses and re-appends the audio with its offset
fixed. The LZ11 encoder emits literals only, never back
references: eight times simpler to implement, at the cost of 12.5% in size.
That, and room for a 3-second sound, is why the banner section is reserved at
512 KB.

### Banner sound

The sound sits after the CGFX in the CBMD, as a CWAV (offset at `0x84`). A WAV
becomes a PCM16 CWAV laid out exactly as bannertool writes it (checked byte for
byte against it), and replaces the template's. Three seconds of stereo PCM16
at 32 kHz is 375 KB, so the template reserves **512 KB** for the banner
(`tools/grow_banner.py` enlarged it from 256 KB). Each forwarder is about
700 KB as a result.

### Title version

The HOME menu caches icons and only reloads them when the title version
changes. The installed version cannot be read from the PC (the SD copy is
encrypted), so `sdmc:/forwarders/versions.txt` keeps a count per title id,
starting at 2048: every rebuild installs over the previous one and refreshes
the icon without uninstalling first.

## Safety

The `0xFF000-0xFFFFF` unique id range is not reserved for these forwarders:
NDS forwarders and homebrew built with a default RSF install titles there too.
So the id hashed from the ROM path is only a starting point:

- The titles installed on the SD card are read first: the folders under
  `Nintendo 3DS\...\title\00040000`. With none at all, the build stops: that is
  the wrong drive.
- An id that holds another installed title is **never** reused. The game moves
  on to the next free id, and the window says so. Since the PC cannot read a
  title's product code (the SD copy is encrypted), an installed title counts as
  this game's forwarder only when the registry says so.
- `sdmc:/forwarders/registry.txt` records the id each ROM received, one
  `TITLEID|path` line per forwarder. Rebuilding a game updates its own
  forwarder, and an id once given to a game is never handed to another, even
  after that forwarder is uninstalled.
- `fwdgen-pc build` checks all this again just before writing, whatever the
  GUI decided.
- Nothing outside the range is ever touched.

## Building

```
sh pc/build.sh
```

needs [zig](https://ziglang.org) (`pip install ziglang`), which cross-compiles
`fwdgen-pc.exe` for Windows from Linux, macOS or Windows. The GUI is a plain
PowerShell script and needs no build.

`template/template.cia` carries the forwarder itself, whose source is
`stub/source/main.c`; `template/template-ds.cia`, the DS one, from
`stub/ds/main.c`. After changing it, rebuild the template with

```
sh stub/build.sh
```

which needs devkitARM and libctru (`DEVKITPRO` set, for instance inside the
`devkitpro/devkitarm` Docker image). It links the stub, writes its segments
into the template's `.code` and exheader with `tools/inject_stub.py`, and
reseals the CIA. The other sections stay where they are, so the code must fit
in the room before the banner; `tools/grow_banner.py` gave the banner 512 KB.

## Tests

The patching routines compile on any PC, where their output was compared byte
for byte against a Python reference, and the CWAV against bannertool's.

```
gcc -O2 -o host/test_sha host/test_sha.c source/sha256.c
./host/test_sha

gcc -O2 -o host/test_idalloc host/test_idalloc.c source/idalloc.c source/sha256.c
./host/test_idalloc

gcc -O2 -o host/test_cwav host/test_cwav.c source/cwav.c
./host/test_cwav

gcc -O2 -o host/test_icon host/test_icon.c source/icongen.c -lm
gcc -O2 -o host/test_banner host/test_banner.c source/bannergen.c source/icongen.c -lm
gcc -O2 -o host/test_patch host/test_patch.c source/cia_patch.c source/sha256.c
gcc -O2 -o host/test_compose host/test_compose.c source/bannergen.c source/icongen.c -lm
gcc -O2 -o host/reseal host/reseal.c source/cia_patch.c source/sha256.c
```

## Limitations

- The banner reservation (512 KB, to fit a 3-second sound) makes every
  forwarder about 700 KB.
- Names are reduced to ASCII in the SMDH titles.
- ROM and core paths are limited to 255 bytes each.
- The forwarder targets a **path**: moving or renaming the game or the core
  breaks it until it is rebuilt. Replacing the core with a newer one under the
  same name needs nothing.

## License

MIT, see [LICENSE](LICENSE).

`source/stb_image.h` is vendored third party code, released by its author into
the public domain (or under MIT, at your option) — either way compatible.
`source/cwav.c` follows the CWAV layout of
[bannertool](https://github.com/Steveice10/bannertool) (MIT).
`source/ndsicon.c` follows the icon extraction of YANBF's `bannergif.py`
(MIT, by Pk11).

## Credits

Image decoding uses [stb_image](https://github.com/nothings/stb). Artwork comes
from [SteamGridDB](https://www.steamgriddb.com) and the
[libretro thumbnail repositories](https://github.com/libretro-thumbnails).

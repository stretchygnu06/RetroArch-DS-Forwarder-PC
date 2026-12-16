RetroArch/DS Forwarder PC
=========================

Two windows in this folder: RetroArch Forwarder PC (RetroArch games) and
DS Forwarder PC (Nintendo DS games, further down). Guia en espanol:
LEEME.txt.

RetroArch Forwarder PC builds a forwarder (CIA) on Windows: a HOME Menu
icon that opens a game on your SD card straight in your installed
RetroArch, with your usual settings, overrides and saves.

OPENING IT
- Double-click "RetroArch Forwarder PC.bat".
- fwdgen-pc.exe, template.cia, FwdArt.cs and Lang.ps1 must be next to it.

LANGUAGE / IDIOMA
- The list next to the SD card switches between Espanol and English; the
  window opens again in the chosen language, which is remembered.
- The first time, the language of Windows is used.

OLD 3DS / 2DS
- The forwarders work on Old 3DS, 2DS, New 3DS and New 2DS: they use the
  normal memory mode (64 MB) and nothing New 3DS only.
- On an Old 3DS the emulators run slower: PlayStation and heavy GBA or
  SNES games may not reach full speed. For GBA, gpsp is the fastest core.

BEFORE STARTING (once)
- The 3DS needs Luma3DS and FBI. If it does not have them, follow
  https://3ds.hacks.guide (free, every model).
- RetroArch from https://buildbot.libretro.com/stable/ (nintendo/3ds).
- The core must be on the SD card as a .3dsx, for example
  sdmc:/retroarch/cores/pcsx_rearmed_libretro.3dsx
  (it comes in RetroArch_3dsx.7z from the libretro buildbot; use the same
  version as your RetroArch).
- The Homebrew Launcher title (000400000D921E00) must be installed: the
  forwarder starts the core through it. Download
  https://github.com/yellows8/hblauncher_loader/releases/download/v1.3/hblauncher_loader_v1.3.zip
  and install the hblauncher_loader.cia inside it with FBI.
- Put the 3DS SD card in the PC (or mount the 3DS over FTP as a drive).
- The game must be on the SD card: the forwarder opens it from there.
- If Windows blocked the files: right-click the zip > Properties >
  Unblock, and unzip it again.

USE
1. Choose the SD card (found by itself when it has a "Nintendo 3DS"
   folder).
2. "Choose game...": .chd, .m3u, .cue, .pbp, etc.
3. Search SteamGridDB and click the logo, background or icon you want.
   Without an API key the libretro title screen is the background.
   Check "Transparent banner" for the logo alone, no background: the
   HOME Menu shows through (the icon always has a background).
   "Sound": the sound when the icon is selected on the HOME Menu. It goes
   by system: the one chosen with a PlayStation game is only used for
   PlayStation games. Choose a WAV (3 seconds at most); "Play" plays it.
   At first no system has a sound: the icon is silent (the template has 1
   second of silence) until you choose one.
   "Publisher": filled in with the platform of the game (PlayStation,
   Game Boy, Super Nintendo...). You can change it before building.
4. "Build CIA". It is saved straight to the "Output" folder (<SD>\cias\
   by default), without asking. "Change..." picks another; it is
   remembered. Next to "Output" you choose how CIAs are laid out:
   - "By platform": each CIA goes to its subfolder: cias\GBA, cias\GB,
     cias\GBC, cias\NES, cias\SNES, cias\PSX, cias\Atari (and cias\NDS in
     DS Forwarder PC).
   - "All together": all in one folder (for example cias\forwarders).
5. On the 3DS: FBI > SD > cias > install the CIA.

LIBRETRO BOX ART
- "Icon: libretro box art": the icon is the box art of the game
  (libretro's Named_Boxarts), whole, over a blurred copy of itself. An
  icon of yours in icons\ still comes first.
- "Banner: libretro box art": the banner is the box art instead of the
  logo and background. With "Transparent banner" the box art stands alone.
- libretro pictures come from its GitHub repositories
  (thumbnails.libretro.com as the fallback). No account needed.

SEVERAL GAMES AT ONCE
- "Several games..." opens a list of every game in a folder of the SD
  card (and its subfolders, if you check the box).
- When there is a .m3u, only the .m3u shows, not its discs. When a game
  has "(Disc 1)", "(Disc 2)"... and no .m3u, the .m3u is written when the
  CIAs are built.
- The .bin files of a .cue do not show, and when a game is there in two
  formats (for example .chd and .cue) only the best one is checked.
- Games that already have a forwarder show unchecked.
- Each game takes its pictures from logos\, covers\ and icons\, and the
  rest from the first SteamGridDB result; the background, if none, from
  libretro. The transparent banner and the sounds of the main window are
  used.
- Double-clicking a game opens it in the main window to adjust it.
- The CIAs go to the "Output" folder.

REVIEW ONE BY ONE
- In "Several games...", check the games and press "Review one by one".
- Each game opens in the main window with its pictures already picked
  (the same as "Build CIAs" would do), and you can change everything:
  logo, background, icon, name, publisher, core.
- "Build CIA and next" builds the CIA and opens the next game. "<" and ">"
  go to the previous or next game without building; your choices for each
  game are kept.
- "Build the rest (auto)" builds all the ones left: those you reviewed
  with your choices, the others with the automatic pick.
- "X" leaves the list. So does choosing another game with "Choose game...".

CARTRIDGE GAMES (GB, GBC, GBA, NES, SNES, ATARI 2600...)
- When a game is chosen, the core is picked by its extension:
  .gb/.gbc gambatte, .gba gpsp, .nes nestopia, .sfc/.smc snes9x2005_plus,
  .a26 stella2014 (when missing, the next one on the SD card).
- .zip files are looked into: a .zip with a .nes goes to nestopia.
- Also picked by extension: Atari 5200/7800/8-bit (.a52 .a78 .atr .xex),
  MSX (.mx1 .mx2), ZX Spectrum (.tzx .z80), Commodore 64 (.d64 .t64),
  Amstrad CPC (.cdt), Pokemon Mini (.min), Vectrex (.vec), Intellivision
  (.int), SG-1000 (.sg), Doom (.wad, prboom) and more: the full table is
  in the README on GitHub.
- .bin and .7z files do not tell their system: they use the core chosen
  in the "Core" list. Check it before building the CIA.
- Any other .3dsx core works too: choose it in "Core" and the game with
  "All files". Arcade .zip files (MAME, FBNeo) are not picked by
  themselves. Some cores need BIOS files in sdmc:/retroarch/system/.
- In "Several games..." each game has its own core ("Core" column), so a
  folder can mix systems.
- The core must be on the SD card as a .3dsx (from RetroArch_3dsx.7z, the
  same version as your RetroArch). The .cia cores of the CIA build do not
  work.
- When a game's core is missing as a .3dsx, the window offers to download
  it (libretro buildbot, nightly, about 3 MB) to <SD>\retroarch\cores\.
  "Several games..." asks once for all the missing ones.

TITLE ID
- The program checks the titles installed on the SD card and the
  registry sdmc:/forwarders/registry.txt, kept on the SD card.
- It never takes the ID of another installed title (your DS forwarders,
  for example): when taken, it takes the next free one and tells you.
- Building a game's CIA again keeps its ID and raises its version, so the
  HOME Menu refreshes the icon when it is installed over the old one.

LOCAL FILES (they come first)
- logos\<game name>.png
- covers\<game name>.png or .jpg   (background)
- icons\<game name>.png

API KEY
- It is kept in settings.json, in this folder, as plain text.
- The first time, the one of PS1 Forwarder Creator Plus is reused if it
  is found in a nearby folder.

When something fails, the details are in log.txt.


DS FORWARDER PC (Nintendo DS games)
===================================

A separate window, in this same folder, to build DS forwarders
(nds-bootstrap) with this tool's banner: SteamGridDB logo and background,
transparent banner or libretro box art. The icon is the game's own, taken
from the ROM.

OPENING IT
- Double-click "DS Forwarder PC.bat".
- template-ds.cia must be next to it. Nothing else is needed on the PC.

ON THE CONSOLE (once)
DS forwarders need two things on the console. Having nds-bootstrap through
TWiLight Menu++ is not enough: forwarders use their own copy, in
sd:/_nds/ntr-forwarder/.
- bootstrap.cia, from YANBF. The 3DS can only enter DS mode through a DSi
  title like that one: the forwarder writes the game's path and jumps
  to it.
- The DS Game Forwarder pack, from NTR_Forwarder: the launcher and the
  copy of nds-bootstrap that bootstrap.cia starts.

The easy way, with Universal-Updater (installed by 3ds.hacks.guide; the
console needs Wi-Fi):
1. Open Universal-Updater, search for YANBF, select it and download its
   "YANBF forwarder pack" entry.
2. That is all: it downloads AND installs bootstrap.cia by itself,
   extracts the forwarder pack to the SD card root and adds apfix.pck and
   widescreen.pck to sd:/_nds/ntr-forwarder/.

By hand (you need 7-Zip, www.7-zip.org, to open the .7z):
1. Download
   https://github.com/YANBForwarder/YANBF/releases/latest/download/bootstrap.cia
   https://github.com/RocketRobz/NTR_Forwarder/releases/latest/download/DS.Game.Forwarder.pack.nds-bootstrap.7z
2. Open the 7z and copy what is INSIDE its "for SD Card root" folder (the
   _nds folder) to the root of the SD card, merging with any _nds folder
   already there.
3. Optional (anti-piracy fixes and widescreen): download apfix.pck and
   widescreen.pck from github.com/taserbolt/APFix-and-Widescreen-TWL into
   sd:/_nds/ntr-forwarder/.
4. Copy bootstrap.cia to the SD card and install it with FBI (SD >
   bootstrap.cia > Install CIA). It can be deleted afterwards.

CHECK: sd:/_nds/ntr-forwarder/sdcard.nds and
sd:/_nds/nds-bootstrap-release.nds must exist (not inside a
"for SD Card root" folder), and FBI > Titles must list 0004800546574452.

- To update nds-bootstrap for the forwarders, extract a newer pack over
  the old one (or download "DS Forwarder Packs" in Universal-Updater).
- If a forwarder says bootstrap.cia is missing, it is not installed.
  If it says "sdcard.nds not found", the forwarder pack is missing or is
  one folder too deep.
- Widescreen and the other per-game options are in the pack's own menu:
  hold Y while the game starts.

USE
1. Choose the SD card and "Choose game...": a .nds on the SD card.
2. The name is filled in with the ROM's title; the publisher with
   "Nintendo DS". You can change both.
3. Choose the logo and background on SteamGridDB, or local files, as in
   RetroArch Forwarder PC.
4. "Sound": the DS boot sound by default when you have it (copied from
   YANBF when its IDs are imported). "Choose..." uses another WAV, "DS"
   goes back to the boot sound, "None" removes it.
5. "Build CIA". It is saved to the "Output" folder (<SD>\cias\ by
   default), without asking. Install it with FBI.

IDS
- IDs go to the same registry as RetroArch Forwarder PC
  (sdmc:/forwarders/registry.txt), so the two windows never give the same
  ID to two games.
- If you made forwarders with YANBF, "Import..." (next to "YANBF IDs")
  copies its ids_anteriores.txt to ids-yanbf.txt, in this folder, and its
  dsboot.wav to sounds\. Those games keep their ID: the new CIA installs
  over the old one. When the YANBF folder is nearby it is imported by
  itself the first time. It is not needed after that.
- The version starts at 2.0.0 and goes up with each CIA, so the HOME Menu
  refreshes the icon and banner.

LOCAL PICTURES (they come before SteamGridDB)
- logos\<name>.png and covers\<name>.png, as in RetroArch Forwarder PC.
- Pictures in YANBF's banners\ folder are used too: as the logo when
  they have transparent parts, as the background otherwise.

SEVERAL GAMES
- "Several games..." lists the .nds files of a folder of the SD card, all
  checked (those with a forwarder too, to rebuild them).
- Each game uses its local pictures and the rest from SteamGridDB; the
  background, if none, from libretro.
- "Review one by one" works as in RetroArch Forwarder PC: each game opens
  with its pictures already picked so you can change anything.

Error details are in log-ds.txt. The settings, in settings-ds.json (the
API key is taken from settings.json the first time).

// DS forwarder stub: the program inside every DS forwarder CIA
// (template/template-ds.cia).
//
// It does what YANBF's forwarder does: writes the game's path where the
// nds-bootstrap forwarder pack reads it (sd:/_nds/ntr-forwarder/path.txt) and
// jumps to YANBF's bootstrap.cia, the DSi-mode title that starts
// nds-bootstrap. A 3DS-mode program cannot start a DS game itself: that
// title has to be installed once on the console.
//
// The PC tool patches the path below in the built CIA (an 8-byte marker
// followed by 256 bytes, as in the RetroArch stub). It is an sdmc:/ path,
// written for nds-bootstrap as sd:/. The second field is unused here and
// only keeps the layout of the RetroArch stub, so the same tool builds both.
#include <3ds.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>

#define PATH_MAX_LEN 256
#define BOOTSTRAP_TID 0x0004800546574452ULL   // YANBF's bootstrap.cia
#define PATH_FILE "sdmc:/_nds/ntr-forwarder/path.txt"

typedef struct { char magic[8]; char path[PATH_MAX_LEN]; } fwd_field;

__attribute__((used, aligned(4))) fwd_field fwd_rom = { "FWD0ROM!", "sdmc:/roms/placeholder.nds" };
__attribute__((used, aligned(4))) fwd_field fwd_core = { "FWD0CRE!", "sdmc:/_nds/ntr-forwarder/path.txt" };

static void say(const char* s) { fputs(s, stdout); }

static void fail(const char* what, Result rc)
{
	static const char hex[] = "0123456789ABCDEF";
	char code[11] = "0x";
	int i;

	gfxInitDefault();
	consoleInit(GFX_TOP, NULL);
	for (i = 0; i < 8; i++) code[2 + i] = hex[((u32)rc >> (28 - 4 * i)) & 0xF];
	code[10] = 0;
	say("\n  Error: "); say(what);
	say("\n  Code : "); say(code);
	say("\n\n  Install bootstrap.cia from the YANBF\n");
	say("  release with FBI, and copy the\n");
	say("  nds-bootstrap forwarder pack to the SD.\n\n  START to exit.\n");
	while (aptMainLoop())
	{
		hidScanInput();
		if (hidKeysDown() & KEY_START) break;
		gfxFlushBuffers();
		gfxSwapBuffers();
		gspWaitForVBlank();
	}
	gfxExit();
}

int main(void)
{
	const char* rom = fwd_rom.path;
	char line[PATH_MAX_LEN + 8];
	u8 param[0x300], hmac[0x20];
	FILE* f;
	Result rc;

	// Touched so the linker keeps the unused field the PC tool looks for.
	(void)*(volatile const char*)fwd_core.path;

	// "sdmc:/Nintendo DS Roms/Game.nds" -> "sd:/Nintendo DS Roms/Game.nds"
	// (no printf family here: it would not fit in the template).
	if (strncmp(rom, "sdmc:/", 6) == 0) { strcpy(line, "sd:"); strncat(line, rom + 5, sizeof(line) - 4); }
	else { strncpy(line, rom, sizeof(line) - 1); line[sizeof(line) - 1] = 0; }

	mkdir("sdmc:/_nds", 0777);
	mkdir("sdmc:/_nds/ntr-forwarder", 0777);
	f = fopen(PATH_FILE, "w");
	if (!f) { fail("could not write " PATH_FILE, 0); return 0; }
	fputs(line, f);
	fclose(f);

	memset(param, 0, sizeof(param));
	memset(hmac, 0, sizeof(hmac));
	rc = APT_PrepareToDoApplicationJump(0, BOOTSTRAP_TID, MEDIATYPE_NAND);
	if (R_SUCCEEDED(rc)) rc = APT_DoApplicationJump(param, sizeof(param), hmac);
	if (R_FAILED(rc)) fail("could not start bootstrap.cia", rc);
	return 0;
}

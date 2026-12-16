# English for RetroArch Forwarder PC and DS Forwarder PC.
#
# Both windows are written in Spanish; T turns any text they show into
# English when the language is "en". Fixed texts are looked up whole; texts
# with data in them (counts, names, paths) match a pattern below. Text with
# several lines is translated line by line, so a message and the error under
# it are each found. Anything not listed is shown as it is.
#
# Keep this file ASCII: Windows PowerShell 5.1 reads it without a BOM.

$script:EnText = @{
    # --- main window
    'Error' = 'Error'
    'Error.' = 'Error.'
    'Listo' = 'Done'
    'Listo.' = 'Ready.'
    'SD:' = 'SD:'
    'Actualizar' = 'Refresh'
    'Si dices que no, el CIA usaria el core elegido en la lista Core.' = 'If you say no, the CIA would use the core chosen in the Core list.'
    'Si dices que no, esos juegos quedan sin marcar.' = 'If you say no, those games stay unchecked.'
    'Elegir juego...' = 'Choose game...'
    'Varios juegos...' = 'Several games...'
    'Ningun juego seleccionado' = 'No game selected'
    'Core:' = 'Core:'
    'Nombre:' = 'Name:'
    'Publisher:' = 'Publisher:'
    'Title ID:' = 'Title ID:'
    'Sonido:' = 'Sound:'
    'Elegir...' = 'Choose...'
    'Probar' = 'Play'
    'Quitar' = 'Remove'
    'Icono...' = 'Icon...'
    'Logo local...' = 'Local logo...'
    'Quitar logo' = 'Remove logo'
    'Fondo local...' = 'Local background...'
    'Quitar fondo' = 'Remove bg'
    'Banner transparente' = 'Transparent banner'
    'Icono: portada de libretro' = 'Icon: libretro box art'
    'Banner: portada de libretro' = 'Banner: libretro box art'
    'Salida:' = 'Output:'
    'Por plataforma' = 'By platform'
    'Todo junto' = 'All together'
    'Cambiar...' = 'Change...'
    'Crear CIA' = 'Build CIA'
    'Crear CIA otra vez' = 'Build CIA again'
    'Crear CIA y siguiente' = 'Build CIA and next'
    'Crear el resto (auto)' = 'Build the rest (auto)'
    'SteamGridDB' = 'SteamGridDB'
    'API key:' = 'API key:'
    'Guardar' = 'Save'
    'Buscar' = 'Search'
    'Consigue tu API key en steamgriddb.com/profile/preferences/api' = 'Get your API key at steamgriddb.com/profile/preferences/api'
    'Elegir automaticamente el primer logo, fondo e icono al elegir juego' = 'Pick the first logo, background and icon when choosing a game'
    'Elegir automaticamente el primer logo y fondo al elegir juego' = 'Pick the first logo and background when choosing a game'
    'Logos' = 'Logos'
    'Fondos (Heroes)' = 'Backgrounds (Heroes)'
    'Portadas (Grids)' = 'Covers (Grids)'
    'Iconos' = 'Icons'
    'Icono del juego' = 'Game icon'
    'YANBF:' = 'YANBF:'
    'IDs YANBF:' = 'YANBF IDs:'
    'este core' = 'this core'
    'portada libretro' = 'libretro box art'
    'sin portada libretro' = 'no libretro box art'
    'fondo libretro' = 'libretro background'
    'SGDB no respondio' = 'SGDB did not answer'
    'logo de banners\ (YANBF)' = 'logo from banners\ (YANBF)'
    'fondo de banners\ (YANBF)' = 'background from banners\ (YANBF)'
    'Importar...' = 'Import...'
    'Ninguno (opcional)' = 'None (optional)'
    'Opcional: importa los IDs de tus forwarders hechos con YANBF (carpeta con ids_anteriores.txt), para instalar encima de ellos.' = 'Optional: imports the IDs of your forwarders made with YANBF (folder with ids_anteriores.txt), to install over them.'
    'Solo hace falta si tienes forwarders hechos con YANBF.' = 'Only needed if you have forwarders made with YANBF.'
    'Carpeta de YANBF con ids_anteriores.txt (YANBF-Windows\generator)' = 'YANBF folder with ids_anteriores.txt (YANBF-Windows\generator)'
    'Esa carpeta no tiene ids_anteriores.txt.' = 'That folder has no ids_anteriores.txt.'
    'No se pudo importar:' = 'Could not import:'
    'Carpeta...' = 'Folder...'
    'DS' = 'DS'
    'Sin' = 'None'

    # --- tooltips
    'Solo el logo en el banner, sin fondo: se ve el fondo del menu HOME. El icono siempre lleva fondo (la 3DS no admite iconos transparentes).' = 'Only the logo on the banner, no background: the HOME Menu shows through. The icon always has a background (the 3DS has no transparent icons).'
    'Solo el logo en el banner, sin fondo: se ve el fondo del menu HOME.' = 'Only the logo on the banner, no background: the HOME Menu shows through.'
    'Usa la portada (Named_Boxarts) de libretro como icono, ajustada al cuadrado sobre ella misma difuminada. Un icono de la carpeta icons\ tiene prioridad.' = 'Uses the libretro box art (Named_Boxarts) as the icon, fitted to a square over a blurred copy of itself. An icon from the icons\ folder comes first.'
    'Usa la portada de libretro como banner en lugar del logo y el fondo. Con "Banner transparente" queda la portada sola.' = 'Uses the libretro box art as the banner instead of the logo and background. With "Transparent banner" the box art stands alone.'
    'Usa la portada (Named_Boxarts) de libretro como banner en lugar del logo y el fondo. Con "Banner transparente" queda la portada sola.' = 'Uses the libretro box art (Named_Boxarts) as the banner instead of the logo and background. With "Transparent banner" the box art stands alone.'
    'Crea los CIAs de todos los juegos de una carpeta de la SD, detectando los .m3u.' = 'Builds the CIAs of every game in a folder of the SD card, finding the .m3u files.'
    'Crea los CIAs de todos los .nds de una carpeta de la SD.' = 'Builds the CIAs of every .nds in a folder of the SD card.'
    'Se llena solo con la plataforma del juego (PlayStation, Game Boy...). Puedes cambiarlo antes de crear el CIA.' = 'Filled in with the platform of the game (PlayStation, Game Boy...). You can change it before building the CIA.'
    'Se llena con el titulo que trae la ROM. Puedes cambiarlo.' = 'Filled in with the title in the ROM. You can change it.'
    'La plataforma, como en RetroArch Forwarder PC. Puedes poner el de la ROM.' = 'The platform, as in RetroArch Forwarder PC. You can put the one of the ROM.'
    'Sonido al seleccionar el icono en el menu HOME, para el sistema del juego elegido (WAV PCM, mono o estereo, maximo 3 segundos).' = 'Sound when the icon is selected on the HOME Menu, for the system of the chosen game (PCM WAV, mono or stereo, 3 seconds at most).'
    'Sonido al seleccionar el icono en el menu HOME (WAV PCM, mono o estereo, maximo 3 segundos).' = 'Sound when the icon is selected on the HOME Menu (PCM WAV, mono or stereo, 3 seconds at most).'
    'El sonido de arranque del DS (dsboot.wav de YANBF).' = 'The DS boot sound (dsboot.wav from YANBF).'
    'Sin sonido.' = 'No sound.'
    'Carpeta donde se guardan los CIAs. Se recuerda (por defecto <SD>\cias).' = 'Folder the CIAs are saved to. It is remembered (<SD>\cias by default).'
    'Por plataforma: cada CIA va a una subcarpeta (GBA, NES, SNES, PSX, NDS...). Todo junto: todos en la misma carpeta.' = 'By platform: each CIA goes to a subfolder (GBA, NES, SNES, PSX, NDS...). All together: all in the same folder.'
    'Juego anterior de la lista (lo que elegiste se conserva).' = 'Previous game of the list (your choices are kept).'
    'Siguiente juego sin crear su CIA.' = 'Next game without building its CIA.'
    'Crea los CIAs que faltan de la lista: los que ya revisaste con lo que elegiste, los demas con la eleccion automatica.' = 'Builds the CIAs left in the list: the ones you reviewed with your choices, the others with the automatic pick.'
    'Salir de la lista.' = 'Leave the list.'
    'El icono original del juego, sacado de la ROM igual que lo hace YANBF.' = 'The original icon of the game, taken from the ROM the way YANBF does.'
    'La carpeta "generator" de YANBF: la que tiene makerom.exe, data\forwarder.elf e ids_anteriores.txt.' = 'YANBF''s "generator" folder: the one with makerom.exe, data\forwarder.elf and ids_anteriores.txt.'
    'Abre los juegos marcados uno tras otro en la ventana principal, con las imagenes ya elegidas, para cambiar lo que quieras antes de crear cada CIA.' = 'Opens the checked games one after another in the main window, with the pictures already picked, to change anything before building each CIA.'
    'El icono no suena al seleccionarlo.' = 'The icon makes no sound when selected.'
    'Sin sonido para este sistema: el icono no suena al seleccionarlo (la plantilla trae 1 segundo de silencio).' = 'No sound for this system: the icon makes no sound when selected (the template has 1 second of silence).'

    # --- status and labels
    '(conecta la SD)' = '(connect the SD card)'
    'No encuentro una SD de 3DS' = 'No 3DS SD card found'
    'SD de 3DS' = '3DS SD card'
    'Falta el core .3dsx en la SD' = 'The .3dsx core is missing on the SD'
    'Este juego ya tiene forwarder: el CIA lo actualiza.' = 'This game already has a forwarder: the CIA updates it.'
    '(ninguno)' = '(none)'
    'portada de libretro' = 'libretro box art'
    '(del logo)' = '(from the logo)'
    'Portada de libretro: no encontrada' = 'libretro box art: not found'
    'Sin imagenes: se usa la de la plantilla.' = 'No pictures: the template one is used.'
    'Descargando imagen...' = 'Downloading picture...'
    'SteamGridDB no encontro ese juego. Prueba con otro nombre.' = 'SteamGridDB did not find that game. Try another name.'
    'Error de busqueda.' = 'Search error.'
    'Error de SteamGridDB.' = 'SteamGridDB error.'
    'API key guardada.' = 'API key saved.'
    'Buscando portada en libretro...' = 'Looking for the libretro box art...'
    'Buscando pantalla de titulo en libretro...' = 'Looking for the libretro title screen...'
    'Revisando el Title ID...' = 'Checking the Title ID...'
    'Creando banner, icono y CIA...' = 'Building banner, icon and CIA...'
    'Lista terminada' = 'List done'
    'Lista' = 'List'
    'Lista cerrada.' = 'List closed.'
    'No encontrada: elige la carpeta' = 'Not found: choose the folder'
    'Arranque de DS' = 'DS boot'
    'Sin sonido' = 'No sound'
    'Falta la carpeta de YANBF.' = 'The YANBF folder is missing.'
    'Mismo ID que su forwarder de YANBF: el CIA lo reemplaza.' = 'Same ID as its YANBF forwarder: the CIA replaces it.'
    'Mismo ID que tenia en YANBF (no esta instalado ahora).' = 'Same ID it had in YANBF (not installed now).'
    'Instalalo en la 3DS con FBI.' = 'Install it on the 3DS with FBI.'
    'Instalalo en la 3DS con FBI. Si el juego ya tenia forwarder, se instala encima.' = 'Install it on the 3DS with FBI. If the game had a forwarder, it installs over it.'
    'Instalalos en la 3DS con FBI.' = 'Install them on the 3DS with FBI.'
    'CIA creado:' = 'CIA built:'
    'Listo: ya estan todos los CIAs de la lista en' = 'Done: every CIA of the list is in'

    # --- errors
    'Falta la API key de SteamGridDB.' = 'The SteamGridDB API key is missing.'
    'No hay carpeta de salida: conecta la SD o elige una con "Cambiar...".' = 'No output folder: connect the SD card or choose one with "Change...".'
    'No hay carpeta de salida.' = 'No output folder.'
    'Primero conecta la SD de tu 3DS y dale a Actualizar.' = 'Connect the SD card of your 3DS first and press Refresh.'
    'Primero elige un juego de la SD.' = 'Choose a game from the SD card first.'
    'La ruta del juego es demasiado larga (maximo 255 caracteres).' = 'The path of the game is too long (255 characters at most).'
    'La ruta del juego es demasiado larga.' = 'The path of the game is too long.'
    'No se pudo elegir un Title ID. Revisa que la SD sea la de tu 3DS.' = 'Could not choose a Title ID. Check that the SD card is the one of your 3DS.'
    'No se pudo elegir un Title ID.' = 'Could not choose a Title ID.'
    'Escribe un nombre para el juego.' = 'Type a name for the game.'
    'Marca al menos un juego.' = 'Check at least one game.'
    'Ese juego todavia no tiene .m3u: crealo con "Crear CIAs" o abre un disco.' = 'That game has no .m3u yet: build it with "Build CIAs" or open one disc.'
    'No quedan IDs libres en el rango de YANBF.' = 'No free IDs left in the YANBF range.'
    'No encuentro la carpeta de YANBF (makerom.exe y data\forwarder.elf).' = 'The YANBF folder was not found (makerom.exe and data\forwarder.elf).'
    'Esa carpeta no tiene makerom.exe, data\forwarder.elf y data\build-cia.rsf.' = 'That folder has no makerom.exe, data\forwarder.elf and data\build-cia.rsf.'
    'Falta la carpeta de YANBF: dale a "Carpeta..." y elige su carpeta generator.' = 'The YANBF folder is missing: press "Folder..." and choose its generator folder.'
    'No se pudo crear el CIA:' = 'Could not build the CIA:'
    'No se pudo descargar la imagen:' = 'Could not download the picture:'
    'Error al buscar en SteamGridDB:' = 'Error searching SteamGridDB:'
    'Error al cargar imagenes de SteamGridDB:' = 'Error loading pictures from SteamGridDB:'
    'No se pudo reproducir:' = 'Could not play it:'
    'No se pudo leer la ROM:' = 'Could not read the ROM:'
    'No hay ningun core .3dsx en la SD.' = 'There is no .3dsx core on the SD card.'

    # --- dialogs
    'Sonido WAV (*.wav)|*.wav' = 'WAV sound (*.wav)|*.wav'
    'Imagenes (*.png;*.jpg;*.jpeg;*.bmp;*.gif)|*.png;*.jpg;*.jpeg;*.bmp;*.gif' = 'Pictures (*.png;*.jpg;*.jpeg;*.bmp;*.gif)|*.png;*.jpg;*.jpeg;*.bmp;*.gif'
    'Juegos de DS (*.nds;*.dsi)|*.nds;*.dsi|Todos los archivos|*.*' = 'DS games (*.nds;*.dsi)|*.nds;*.dsi|All files|*.*'
    'Carpeta donde guardar los CIAs' = 'Folder to save the CIAs to'
    'Carpeta de juegos en la SD' = 'Games folder on the SD card'
    'Carpeta de juegos de DS en la SD' = 'DS games folder on the SD card'
    'Carpeta "generator" de YANBF (con makerom.exe y data\forwarder.elf)' = 'YANBF "generator" folder (with makerom.exe and data\forwarder.elf)'

    # --- several games
    'Crear CIAs de varios juegos' = 'Build CIAs of several games'
    'Crear CIAs de varios juegos de DS' = 'Build CIAs of several DS games'
    'Carpeta:' = 'Folder:'
    'Subcarpetas' = 'Subfolders'
    'Crear el .m3u de los juegos de varios discos que no lo tengan' = 'Write the .m3u of multi-disc games that have none'
    'No marcar los juegos que ya tienen forwarder' = 'Do not check games that already have a forwarder'
    'SteamGridDB: usar el primer logo, fondo e icono' = 'SteamGridDB: use the first logo, background and icon'
    'SteamGridDB: usar el primer logo y fondo' = 'SteamGridDB: use the first logo and background'
    'Juego' = 'Game'
    'Archivo' = 'File'
    'Core' = 'Core'
    'Estado' = 'Status'
    'ID' = 'ID'
    'Doble clic en un juego: cierra esta ventana y lo abre en la ventana principal para ajustarlo a mano.' = 'Double-click a game: closes this window and opens it in the main window to adjust it by hand.'
    'Elige una carpeta de la SD.' = 'Choose a folder of the SD card.'
    'Marcar todos' = 'Check all'
    'Ninguno' = 'None'
    'Revisar uno por uno' = 'Review one by one'
    'Crear CIAs' = 'Build CIAs'
    'Cerrar' = 'Close'
    'Detener' = 'Stop'
    'Deteniendo despues del juego actual...' = 'Stopping after the current game...'
    'Preparando...' = 'Preparing...'
    'Buscando imagenes...' = 'Looking for pictures...'
    'Creando CIA...' = 'Building CIA...'
    'ya tiene forwarder' = 'has a forwarder'
    'tiene forwarder (instalado)' = 'has a forwarder (installed)'
    'tenia ID en YANBF' = 'had an ID in YANBF'
    'nuevo' = 'new'
    'ruta demasiado larga' = 'path too long'

    # --- format templates (translated before their numbers go in)
    'Creando {0} de {1}: {2}' = 'Building {0} of {1}: {2}'
    'CIA creado: {0}  (Title ID {1}, version {2})' = 'CIA built: {0}  (Title ID {1}, version {2})'
    '{0} logos, {1} fondos, {2} portadas, {3} iconos.' = '{0} logos, {1} backgrounds, {2} covers, {3} icons.'
    '{0} logos, {1} fondos, {2} portadas.' = '{0} logos, {1} backgrounds, {2} covers.'
}

# Texts with data in them: regular expression, then its English.
$script:EnPatterns = @(
    @('^(.*)\\<plataforma>$', '$1\<platform>'),
    @('^Falta (.+) junto a este programa\.$', '$1 is missing next to this program.'),
    @('^SteamGridDB respondio con error en (.+)$', 'SteamGridDB answered with an error at $1'),
    @('^(\d+) core\(s\) \.3dsx$', '$1 .3dsx core(s)'),
    @('^Error: (.*)$', 'Error: $1'),
    @('^El ID (\S+) ya lo usa otro titulo instalado, se usa uno libre\.$', 'ID $1 is taken by another installed title, a free one is used.'),
    @('^ID libre\. (\d+) titulos revisados en la SD\.$', 'Free ID. $1 titles checked on the SD card.'),
    @('^Juego nuevo: ID libre\. (\d+) titulos revisados en la SD\.$', 'New game: free ID. $1 titles checked on the SD card.'),
    @('^Title ID: sin respuesta$', 'Title ID: no answer'),
    @('^(.+): sin sonido$', '$1: no sound'),
    @('^Sonido para (.+)$', 'Sound for $1'),
    @('^Codigo: (.*)$', 'Game code: $1'),
    @('^Publisher de la ROM: (.*)$', 'ROM publisher: $1'),
    @('^Logo: \(ninguno\)$', 'Logo: (none)'),
    @('^Fondo: \(ninguno\)$', 'Background: (none)'),
    @('^Fondo: (.*)$', 'Background: $1'),
    @('^Icono: portada de libretro$', 'Icon: libretro box art'),
    @('^Icono: \(del logo\)$', 'Icon: (from the logo)'),
    @('^Icono: \(ninguno\)$', 'Icon: (none)'),
    @('^Icono: (.*)$', 'Icon: $1'),
    @('^Banner: portada de libretro$', 'Banner: libretro box art'),
    @("^Buscando '(.*)' en SteamGridDB\.\.\.$", 'Searching SteamGridDB for ''$1''...'),
    @('^Cargando imagenes de (.*)\.\.\.$', 'Loading pictures of $1...'),
    @('^(\d+) logos, (\d+) fondos, (\d+) portadas, (\d+) iconos\.$', '$1 logos, $2 backgrounds, $3 covers, $4 icons.'),
    @('^(\d+) logos, (\d+) fondos, (\d+) portadas\.$', '$1 logos, $2 backgrounds, $3 covers.'),
    @('^Juegos\|(.*)\|Todos los archivos\|\*\.\*$', 'Games|$1|All files|*.*'),
    @('^El juego tiene que estar en la SD \((.+)\), porque el forwarder lo abre desde ahi\.$', 'The game has to be on the SD card ($1), because the forwarder opens it from there.'),
    @('^El juego tiene que estar en la SD \((.+)\)\.$', 'The game has to be on the SD card ($1).'),
    @('^La carpeta tiene que estar en la SD \((.+)\)\.$', 'The folder has to be on the SD card ($1).'),
    @('^Copia pcsx_rearmed_libretro\.3dsx \(de RetroArch_3dsx\.7z\) a (.+)$', 'Copy pcsx_rearmed_libretro.3dsx (from RetroArch_3dsx.7z) to $1'),
    @('^CIA creado: (.+)  \(Title ID (\S+), version (\S+)\)$', 'CIA built: $1  (Title ID $2, version $3)'),
    @('^Juego (\d+) de (\d+) \((\d+) hechos\)$', 'Game $1 of $2 ($3 done)'),
    @('^Creando (\d+) de (\d+): (.*)$', 'Building $1 of $2: $3'),
    @('^Lista: (\d+) CIAs creados, (\d+) con error \(detalle en (\S+)\)\.$', 'Done: $1 CIAs built, $2 with errors (details in $3).'),
    @('^Lista: (\d+) CIAs creados\.$', 'Done: $1 CIAs built.'),
    @('^(\d+) CIAs creados en$', '$1 CIAs built in'),
    @('^(\d+) con error \(detalle en (\S+)\)$', '$1 with errors (details in $2)'),
    @('^(\d+) juegos encontrados, (\d+) marcados\.$', '$1 games found, $2 checked.'),
    @('^(\d+) creados, (\d+) con error, (-?\d+) pendientes\.$', '$1 built, $2 with errors, $3 left.'),
    @('^Terminado: (\d+) CIAs en (.+?), (\d+) con error \(detalle en (\S+)\)\. Instalalos con FBI\.$', 'Finished: $1 CIAs in $2, $3 with errors (details in $4). Install them with FBI.'),
    @('^Terminado: (\d+) CIAs en (.+)\. Instalalos con FBI\.$', 'Finished: $1 CIAs in $2. Install them with FBI.'),
    @('^Listo, (\S+) \(ID movido\)$', 'Done, $1 (ID moved)'),
    @('^Listo, (\S+) \(actualizado\)$', 'Done, $1 (updated)'),
    @('^Listo, v(\S+) \(reemplaza\)$', 'Done, v$1 (replaces)'),
    @('^Listo, v(\S+) \(nuevo\)$', 'Done, v$1 (new)'),
    @('^Listo, (\S+)$', 'Done, $1'),
    @('^(.+) \(elegido\)$', '$1 (picked)'),
    @('^(\S+) \(falta \.3dsx\)$', '$1 (.3dsx missing)'),
    @('^Falta el core (\S+) en la SD\.$', 'The core $1 is missing on the SD.'),
    @('^Solo esta (\S+), que no sirve para forwarders\.$', 'There is only $1, which does not work for forwarders.'),
    @('^Puedo descargarlo del buildbot de libretro \(nightly, unos 3 MB\) a (.+)\. Descargarlo ahora\?$', 'I can download it from the libretro buildbot (nightly, about 3 MB) to $1. Download it now?'),
    @('^Faltan estos cores \.3dsx en la SD: (.+)\.$', 'These .3dsx cores are missing on the SD: $1.'),
    @('^Puedo descargarlos del buildbot de libretro \(nightly, unos 3 MB cada uno\) a (.+)\. Descargarlos ahora\?$', 'I can download them from the libretro buildbot (nightly, about 3 MB each) to $1. Download them now?'),
    @('^Descargando (\S+)\.\.\.$', 'Downloading $1...'),
    @('^No se pudo descargar (\S+):$', 'Could not download $1:'),
    @('^se creara \.m3u \((\d+) discos\)$', '.m3u will be written ($1 discs)'),
    @('^otro formato de (.+)$', 'another format of $1'),
    @('^(\d+) juegos en ids_anteriores\.txt$', '$1 games in ids_anteriores.txt'),
    @('^(\d+) juegos importados$', '$1 games imported'),
    @('^IDs de YANBF importados: (\d+) juegos\.$', 'YANBF IDs imported: $1 games.'),
    @('^ROM: no se pudo leer$', 'ROM: could not be read'),
    @('^Transparente: (si|no)  Portada: (.+)  Sonido: por sistema$', 'Transparent: $1  Box art: $2  Sound: per system'),
    @('^Transparente: (si|no)   Portada como banner: (si|no)   Sonido: (.*)   Publisher: (.*)$', 'Transparent: $1   Box art banner: $2   Sound: $3   Publisher: $4')
)

# Words left inside a translated pattern ("si", "icono y banner").
$script:EnWords = @{ 'si' = 'yes'; 'no' = 'no'; 'icono y banner' = 'icon and banner'; 'icono' = 'icon'; 'banner' = 'banner'; 'Sin sonido' = 'No sound'; 'Arranque de DS' = 'DS boot' }

function Get-EnLine([string]$line) {
    if ($script:EnText.ContainsKey($line)) { return $script:EnText[$line] }
    foreach ($p in $script:EnPatterns) {
        if ($line -cmatch $p[0]) {
            $out = $line -creplace $p[0], $p[1]
            foreach ($w in $script:EnWords.Keys) { $out = $out -creplace ('(?<=: )' + [regex]::Escape($w) + '(?=\s|$)'), $script:EnWords[$w] }
            return $out
        }
    }
    return $line
}

# The text in the language of the window.
function T([string]$s) {
    if ($script:Lang -ne 'en' -or -not $s) { return $s }
    return (($s -split "`n") | ForEach-Object { Get-EnLine ($_.TrimEnd("`r")) }) -join "`n"
}

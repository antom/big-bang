# Big Bang - Utilities, Notes, Etc

A variety of notes, dissections & stuff relating to [**Big Bang**](https://www.computinghistory.org.uk/det/21574/Big%20Bang/) by [Psycore](https://www.computinghistory.org.uk/cgi/archive.pl?type=Games&author=Psycore), originally released on the Acorn Archimedes in February 1995, then ported and released to [DOS version](https://archive.org/details/BIGBANGDOSFULL) later that year.

[C code from the DOS port](https://archive.org/download/tekno-5-1997/TEKNO%205-1997.iso/FREEMIND%2FGAMES%2FBIGBANG%2FBUNNY.C) was discovered on [the CD-ROM distributed with Tekno Magazine 05/97](https://archive.org/details/tekno-5-1997) along with the full copy of the game (missing a couple of audio sample files, but as they re-use the Acorn ones they can be re-instated easily enough). Thanks to [@gyrominiac](https://gyrominiac.nekoweb.org/) for making me aware of this.

## Documents

### docs/dos-compilation.md

Quick breakdown of the `LOVE.BAT` batch file used as a build script.

### docs/file-comparison-overview.md

A table listing all files across the two versions, mapping out matches between the two in terms of content, sizes & general purpose.

## Tools

### `bb-convert-audio.sh`

**Requires [ffmpeg](https://ffmpeg.org/)**

This little bash script helps convert all the 8-bit signed linear audio samples into slightly more accessible audio format (eg. ogg/wav/etc). Targets the Archimedes version, but could be modified to work with the DOS version as well.

### `explode,feb`

**Requires BootCmds / CLib in !System (or to be manually loaded into memory)**

A small helper Obey file to be used in conjunction with [**bbutils**](https://www.phlamethrower.co.uk/riscos/bbutils.php) to de-compress all the assets known to be compressed.

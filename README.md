![fish-archive logo](./assets/logo.png)

# fish-archive

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-archive
```

## Usage

### `extract`

Extract one or more archives.

```fish
extract foo.tar.gz         # runs `tar xvzf foo.tar.gz`
extract foo.tar.gz bar.zip # runs `tar xvzf foo.tar.gz`, then `unzip bar.zip`
```

### `compress`

Compress files and directories into an archive. With two or more arguments, a first argument that has an archive extension names the output, and the extension picks the format. Otherwise the name is chosen for you. An existing file is never overwritten.

```fish
compress foo.zip foo bar # creates foo.zip from foo and bar
compress foo             # creates foo.tar.gz
compress foo bar         # creates archive.tar
```

Formats such as `.gz` and `.xz` hold a single file, not a directory.

The `compress` command takes the place of the [ncompress](https://github.com/vapier/ncompress) program of the same name. Run `command compress` to use that one.

### Supported formats

The table lists the formats that `extract` handles. `compress` creates the same formats, except `.iso` and `.lrz` (including `.tar.lrz`).

| Supported | Extension                    | Description                          |
| :-------: | :--------------------------- | :----------------------------------- |
|    ✅     | `7z`                         | 7zip file                            |
|    ✅     | `Z`                          | Z archive (LZW)                      |
|    ✅     | `bz2`, `bz`                  | Bzip2 file                           |
|    ✅     | `gz`                         | Gzip file                            |
|    ✅     | `iso`                        | Optical Disc Image                   |
|    ✅     | `jar`                        | Java Archive                         |
|    ✅     | `lrz`                        | LRZ archive                          |
|    ✅     | `lz4`                        | LZ4 archive                          |
|    ✅     | `lzma`                       | LZMA archive                         |
|    ✅     | `tar.Z`, `taz`               | Tarball with LZW compression         |
|    ✅     | `tar.bz2`, `tbz2`            | Tarball with bzip2 compression       |
|    ✅     | `tar.bz`, `tbz`              | Tarball with bzip compression        |
|    ✅     | `tar.gz`, `tgz`              | Tarball with gzip compression        |
|    ✅     | `tar.lrz`                    | Tarball with lrzip compression       |
|    ✅     | `tar.lz4`                    | Tarball with lz4 compression         |
|    ✅     | `tar.lz`                     | Tarball with lzip compression        |
|    ✅     | `tar.lzo`                    | Tarball with lzop compression        |
|    ✅     | `tar.xz`, `txz`              | Tarball with lzma2 compression       |
|    ✅     | `tar.lzma`, `tar.zma`, `tlz` | Tarball with lzma compression        |
|    ✅     | `tar.zst`, `tzst`            | Tarball with zstd compression        |
|    ✅     | `tar`                        | Tarball                              |
|    ✅     | `xpi`                        | Mozilla XPI module file              |
|    ✅     | `xz`                         | LZMA2 archive                        |
|    ✅     | `zip`                        | Zip archive                          |
|    ✅     | `zst`                        | Zstandard file (zstd)                |
|    ✅     | `zz`                         | ZLIB file                            |
|    ❌     | `aar`                        | Android library file                 |
|    ❌     | `apk`                        | Android app file                     |
|    ❌     | `cab`                        | Microsoft cabinet archive            |
|    ❌     | `cpio`                       | Cpio archive                         |
|    ❌     | `deb`                        | Debian package                       |
|    ❌     | `ear`                        | Enterprise Application aRchive       |
|    ❌     | `ipa`                        | iOS app package                      |
|    ❌     | `ipsw`                       | iOS firmware file                    |
|    ❌     | `rar`                        | WinRAR archive                       |
|    ❌     | `rpm`                        | RPM package                          |
|    ❌     | `sublime-package`            | Sublime Text package                 |
|    ❌     | `war`                        | Web Application archive (Java-based) |

## Requirements

Requires the tool for each format you use, such as `tar`, `gzip`, `bzip2`, `xz`, `zip`, `unzip`, or `7z`.

## Acknowledgement

This was a fork of [shoriminimoe/fish-extract](https://github.com/shoriminimoe/fish-extract), with added support for compressing files.

## License

[MIT](./LICENSE)

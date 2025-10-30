# unpack.sh

A lightweight and reliable **Bash script** for recursively extracting compressed files of multiple formats.  
Designed for system administrators, lab engineers, and developers who frequently handle large sets of nested archives.

---

## Features

- **Recursive extraction** — automatically unpacks archives within archives.  
- **Multi-format support** — handles `.zip`, `.tar`, `.tar.gz`, `.bz2`, `.xz`, `.Z`, and more.
- **Recursive mode (`-r`)** — automatically unpacks archives within archives when enabled.  
- **Verbose mode (`-v`)** — shows detailed logs of each extracted file.  
- **Error handling** — gracefully skips invalid or corrupted files.  
- **File counter** — reports the total number of extracted files.  
- **Exit codes** — returns `0` on success, non-zero on errors.

---

## Usage

```bash
./unpack.sh [-v] [-r] <file-or-directory>

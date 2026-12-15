#!/usr/bin/env python3
"""Preview or install the selected desktop files without overwriting local edits."""

import argparse
import os
from pathlib import Path
import tempfile

ROOT = Path(__file__).resolve().parent
FILES = [
    Path(line) for line in (ROOT / "files.txt").read_text().splitlines()
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="copy missing files")
    parser.add_argument("--target", type=Path, default=Path.home(), help="home directory")
    args = parser.parse_args()
    if os.geteuid() == 0:
        parser.error("Run as a regular user.")
    target = args.target.resolve(strict=True)
    pending = []
    conflicts = []
    for path in FILES:
        if path.parts[:1] not in [(".config",), (".local",)] or ".." in path.parts:
            parser.error(f"Invalid path: {path}")
        source = ROOT / "home" / path
        dest = target / path
        if source.resolve() != source or dest.resolve() != dest or dest.is_symlink():
            parser.error(f"Symbolic link in path: {path}")
        data = source.read_bytes()
        if not dest.exists():
            pending.append((dest, data))
            print("ADD ", dest)
        elif dest.is_file() and dest.read_bytes() == data:
            print("KEEP", dest)
        else:
            conflicts.append(dest)
            print("DIFF", dest)
    if conflicts:
        parser.error("Resolve DIFF entries manually before installation.")
    if not args.apply:
        print("Preview only. Use --apply to install.")
        return
    for dest, data in pending:
        dest.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.NamedTemporaryFile(dir=dest.parent) as temp:
            temp.write(data)
            temp.flush()
            os.link(temp.name, dest)
    print(f"Installed {len(pending)} files.")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Validate Hackelaga editions.json registry and referenced docs."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

EDITION_RE = re.compile(r"^20[2-9][0-9]-(0[1-9]|1[0-2])$")
SLUG_RE = re.compile(r"^[a-z0-9][a-z0-9-]{1,60}[a-z0-9]$")


def validate(root: Path) -> list[str]:
    errors: list[str] = []
    reg_path = root / "editions.json"
    if not reg_path.is_file():
        return [f"missing {reg_path}"]

    try:
        data = json.loads(reg_path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as exc:
        return [f"invalid JSON in editions.json: {exc}"]

    if data.get("organization") != "hackelaga":
        errors.append("organization must be 'hackelaga'")

    seen_motions: set[str] = set()
    for m in data.get("motions", []):
        mid = str(m.get("id", ""))
        if not mid or mid in seen_motions:
            errors.append(f"duplicate or empty motion id: {mid!r}")
        seen_motions.add(mid)
        doc = m.get("doc")
        if not doc or not (root / doc).is_file():
            errors.append(f"motion {mid} missing doc: {doc}")

    seen_editions: set[str] = set()
    for e in data.get("editions", []):
        eid = str(e.get("id", ""))
        if not SLUG_RE.fullmatch(eid) or eid in seen_editions:
            errors.append(f"invalid or duplicate edition id: {eid!r}")
        seen_editions.add(eid)
        ed = str(e.get("edition", ""))
        if not EDITION_RE.fullmatch(ed):
            errors.append(f"edition {eid} has invalid YYYY-MM edition: {ed!r}")
        doc = e.get("doc")
        if not doc or not (root / doc).is_file():
            errors.append(f"edition {eid} missing doc: {doc}")

    return errors


def main() -> int:
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
    errs = validate(root.resolve())
    if errs:
        for err in errs:
            print(f"FAIL: {err}", file=sys.stderr)
        return 1
    print(f"PASS: hackelaga registry valid ({root.resolve()})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

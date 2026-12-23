#!/usr/bin/env bash
# Scaffold a new Hackelaga hackathon repo from hackelaga/hackathon-template
# and register it in editions.json. Defaults to dry-run; pass --apply to run live.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./scripts/new-hackathon.sh <YYYY-MM> <slug> "<Title>" [--private] [--apply]

Example:
  ./scripts/new-hackathon.sh 2027-01 trust-ledger "Open Trust Ledger" --apply
EOF
}

if [[ $# -lt 3 ]]; then
  usage
  exit 2
fi

EDITION="$1"
SLUG="$2"
TITLE="$3"
shift 3

VISIBILITY="--public"
APPLY="0"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --private) VISIBILITY="--private" ;;
    --public) VISIBILITY="--public" ;;
    --apply) APPLY="1" ;;
    -h|--help) usage; exit 0 ;;
    *) echo "ERROR: unknown flag: $1" >&2; exit 2 ;;
  esac
  shift
done

if [[ ! "$EDITION" =~ ^20[2-9][0-9]-(0[1-9]|1[0-2])$ ]]; then
  echo "ERROR: edition must match YYYY-MM (got '$EDITION')" >&2
  exit 1
fi

if [[ ! "$SLUG" =~ ^[a-z0-9][a-z0-9-]{1,40}[a-z0-9]$ ]]; then
  echo "ERROR: slug must be lowercase kebab-case 3..42 chars (got '$SLUG')" >&2
  exit 1
fi

ORG="hackelaga"
TEMPLATE="${ORG}/hackathon-template"
REPO_NAME="hack-${EDITION}-${SLUG}"
FULL_REPO="${ORG}/${REPO_NAME}"
EDITION_ID="${EDITION}-${SLUG}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EDITION_DIR="${ROOT_DIR}/editions/${EDITION_ID}"

if [[ "$APPLY" != "1" ]]; then
  echo "DRY-RUN new-hackathon"
  echo "  repo:     ${FULL_REPO} (${VISIBILITY}) from ${TEMPLATE}"
  echo "  title:    ${TITLE}"
  echo "  topics:   hackelaga,hackathon,edition-${EDITION}"
  echo "  dossier:  editions/${EDITION_ID}/README.md"
  echo "Re-run with --apply to execute live."
  exit 0
fi

command -v gh >/dev/null 2>&1 || { echo "ERROR: gh CLI required" >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "ERROR: python3 required" >&2; exit 1; }

gh repo create "$FULL_REPO" \
  --template "$TEMPLATE" \
  "$VISIBILITY" \
  --description "Hackelaga ${EDITION} Hackathon: ${TITLE}"

gh api -X PUT "repos/${FULL_REPO}/topics" \
  -f "names[]=hackelaga" \
  -f "names[]=hackathon" \
  -f "names[]=edition-${EDITION}" >/dev/null

mkdir -p "$EDITION_DIR"
cat > "${EDITION_DIR}/README.md" <<EOF
# Edition ${EDITION}: ${TITLE}

**Verdict:** Hackathon repository live at [https://github.com/${FULL_REPO}](https://github.com/${FULL_REPO}).

## Links

- **Repository:** [https://github.com/${FULL_REPO}](https://github.com/${FULL_REPO})
- **Charter:** [https://github.com/${FULL_REPO}/blob/main/HACKATHON.md](https://github.com/${FULL_REPO}/blob/main/HACKATHON.md)
- **Postmortem:** [https://github.com/${FULL_REPO}/blob/main/POSTMORTEM.md](https://github.com/${FULL_REPO}/blob/main/POSTMORTEM.md)
EOF

python3 - "$ROOT_DIR/editions.json" "$EDITION_ID" "$EDITION" "$TITLE" "$FULL_REPO" <<'PY'
import json, sys
from pathlib import Path

path = Path(sys.argv[1])
eid, edition, title, full_repo = sys.argv[2:6]
data = json.loads(path.read_text(encoding="utf-8"))
editions = data.setdefault("editions", [])
if not any(e.get("id") == eid for e in editions):
    editions.append({
        "id": eid,
        "edition": edition,
        "title": title,
        "status": "active",
        "motion_id": None,
        "repo": f"https://github.com/{full_repo}",
        "doc": f"editions/{eid}/README.md",
    })
path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
PY

python3 "${ROOT_DIR}/scripts/validate-registry.py" "${ROOT_DIR}"
echo "CREATED https://github.com/${FULL_REPO} and registered ${EDITION_ID}"

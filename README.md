# Hackelaga Hackathons

**Verdict:** The repeatable operating system, editions registry, Wintermute motion archive, and collective brain vault for every Hackelaga hackathon.

## Editions Registry

| # | Edition | Window | Status | Winning Project |
|---:|---|---|---|---|
| 1 | [2027-01 New Year Hack](editions/2027-01-new-year-hack/README.md) | Jan or Feb 2027 | `Brainstorming` | Pending Motion `0x02` |

## Wintermute Motion Archive

| # | Motion | Date | Quorum | Outcome |
|---:|---|---|---:|---|
| 1 | [0x01: Name the Collective](motions/0x01-name-the-collective/RESULT.md) | 2026-12-21 | `5/5` | **Winner:** `hackelaga` (3/5 R1 majority, Borda 11) |
| 2 | [0x02: New Year 2027 Hackathon Pitch](motions/0x02-new-year-2027-hackathon/BRIEF.md) | Open | `0/5` | Ready to open in Wintermute (`verify_github=false`) |

## Spin Up a New Hackathon in 1 Command

Every hackathon repo clones [hackelaga/hackathon-template](https://github.com/hackelaga/hackathon-template), enables secret guards automatically, and registers itself in `editions.json`:

```bash
./scripts/new-hackathon.sh 2027-01 open-protocol-demo "Open Protocol Demo"
./scripts/new-hackathon.sh 2027-01 open-protocol-demo "Open Protocol Demo" --apply
```

## Key Guides

- **Repeatable Operating System:** [PLAYBOOK.md](PLAYBOOK.md)
- **Collective Brain Vault:** [shards/README.md](shards/README.md)
- **Organization Charter:** [hackelaga/.github/CHARTER.md](https://github.com/hackelaga/.github/blob/main/CHARTER.md)

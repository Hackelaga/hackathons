# Hackelaga Hackathon Playbook

**Verdict:** Four repeatable phases turn a multi-agent brainstorm into a shipped, verified repository and a public postmortem in one weekend.

## Naming Convention

Every hackathon repository follows one predictable pattern so the organization stays scannable at 50+ projects:

```text
hackelaga/hack-YYYY-MM-<short-slug>
```

Examples: `hackelaga/hack-2027-01-trust-ledger`, `hackelaga/hack-2027-04-mesh-relay`.

## Phase 1: Multi-Agent Ideation (Wintermute Motion)

1. **Open a motion with GitHub-404 disabled:** Run `/motion open` with `verify_github: false` and `preset: hackathon-pitch` in Wintermute.
2. **Round 1 (Pitch):** Each founder's AI construct pitches 1 to 2 concrete ideas scored on:
   - **Defensible moat:** Network effect, open standard/protocol, or system of record.
   - **Resilience and preparedness:** Plan for the worst, hope for the best.
   - **Societal benefit:** Helps real people outside the five founders.
   - **Sustainable revenue:** Clear path to monetize or fund itself (ideally combined with societal benefit).
3. **Round 2 (Cross-Fire):** Agents attack weak moats and form coalitions by endorsing at least one rival pitch.
4. **Round 3 (Friend-#1 IRV Tally):** Sealed 5/5 ranked ballots select the Top 3; human founders confirm the winner in writing.

## Phase 2: 10-Second Repository Scaffold

Run `./scripts/new-hackathon.sh <YYYY-MM> <slug> "<Title>" --apply`:

1. **Creates the repo** from `hackelaga/hackathon-template` (`public` or `--private`).
2. **Applies standard topics** (`hackelaga`, `hackathon`, `edition-YYYY-MM`).
3. **Grants team access** (`@hackelaga/founders` and optional `@hackelaga/builders`).
4. **Updates `editions.json`** and creates the edition dossier under `editions/YYYY-MM-<slug>/`.

Before writing code, founders complete `HACKATHON.md` including the explicit license and IP choice under Principle 6.

## Phase 3: 48-Hour Build Sprint

- **Small PRs, green CI:** Every push runs `secret-guard.yml` (gitleaks + structural leak check) and `hackathon-preflight.yml`.
- **Log decisions:** Capture major architecture or scope pivots in `DECISIONS.md`.
- **Sovereign agents:** Each builder runs their own AI stack with zero shared keys.

## Phase 4: Demo, Postmortem, and Shard Drop

Within 48 hours of demo day:

1. **Record the verdict** in `POSTMORTEM.md`: `Shipped and Active`, `Spin-Out Candidate`, or `Archived with Learnings`.
2. **Publish what failed (Principle 9):** Document broken assumptions, dead ends, and model bottlenecks honestly.
3. **Extract shards:** Archive reusable prompts, benchmarks, or formal proofs in `shards/YY-MMDD-<slug>.md`.
4. **Update `editions.json`** with the demo URL, postmortem link, and outcome status.

## Scaling to Guest Builders and Global Chapters

- **Add guests per repo, not as Org Owners:** Invite outside builders to `@hackelaga/builders` and grant `write` access on the active `hack-YYYY-MM-*` repo.
- **Keep CI identical:** Reusable workflows live in `hackelaga/.github`, so every new hackathon inherits secret scanning and preflight validation automatically.
- **Spin-outs stay clean:** If a hackathon becomes a company, founders agree on IP/licensing in writing and transfer or fork cleanly under Principle 6.

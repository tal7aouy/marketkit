# Contributing

Thanks for your interest in improving MarketKit.

## Getting Started

```bash
git clone https://github.com/tal7aouy/marketkit.git
cd marketkit
./install.sh
```

Start a new Claude Code session to pick up the installed skills.

## Project Layout

| Path | What lives there |
|------|------------------|
| `market/SKILL.md` | Main orchestrator — routes every `/market` command |
| `skills/<name>/SKILL.md` | One sub-skill per command |
| `agents/<name>.md` | Subagents launched in parallel by `/market audit` |
| `scripts/*.py` | Python helpers invoked by skills |
| `templates/*.md` | Reusable marketing templates |

## Adding a New Skill

1. Create `skills/market-<name>/SKILL.md`.
2. Add the command to the routing table in `market/SKILL.md`.
3. Add the skill name to the `SKILLS` array in **both** `install.sh` and `uninstall.sh`.
4. Add a row to the command tables in `README.md` and the installer's summary output.
5. Reinstall and verify the command works end to end in a fresh session.

Skipping step 3 is the most common mistake — the skill will work locally but never install for anyone else.

## Conventions

- **Skills** are written as instructions to Claude, in second person ("You analyze…"), not as documentation about Claude.
- **Output files** are uppercase-kebab Markdown at the repo root (`MARKETING-AUDIT.md`), one per command.
- **Scoring** stays on the 0–100 scale with the weights defined in `market/SKILL.md`. If you change a weight, change it everywhere it is documented.
- **Shell scripts** target Bash 3.2 (macOS default) and run under `set -euo pipefail`.
- **Python scripts** target 3.8+, standard library only unless the dependency is added to `requirements.txt` and treated as optional.

## Before You Open a PR

```bash
bash -n install.sh && bash -n uninstall.sh     # shell syntax
python3 -m compileall -q scripts/              # python syntax
shellcheck install.sh uninstall.sh             # if available
```

Then open a PR against `main` describing what changed and how you verified it.

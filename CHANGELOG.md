# Changelog

All notable changes to this project are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.1.0] — 2026-07-20

### Added
- `--help` and `--version` flags on `install.sh`.
- `CLAUDE_CONFIG_DIR` support so both scripts honor a non-default Claude Code config directory.
- `MARKETKIT_REPO` override for the remote (`curl | bash`) install source.
- Confirmation prompt on `uninstall.sh`, with `-y` / `--yes` to skip it.
- `CONTRIBUTING.md`, `CHANGELOG.md`, and a CI workflow linting shell and Python sources.

### Fixed
- Remote install failures were silently swallowed: `git clone` errors went to `/dev/null` and the
  `$?` check after it was unreachable under `set -e`. Clone failure now reports the URL and exits.
- Temp clone directory is now removed via an `EXIT` trap, so a mid-install failure no longer leaks it.
- `install.sh` no longer breaks under `set -u` when `BASH_SOURCE` is unset (piped-to-bash installs).

### Changed
- Both scripts run under `set -euo pipefail` and suppress ANSI colors when output is not a TTY.
- Repository moved to `github.com/tal7aouy/marketkit`.

## [1.0.0] — 2026-07-20

### Added
- Initial release: 15 skills, 5 parallel audit agents, 4 Python scripts, 6 templates,
  Markdown and PDF report generation.

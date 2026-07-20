#!/usr/bin/env bash
# MarketKit — Uninstaller
# Repo: https://github.com/tal7aouy/marketkit
set -euo pipefail

if [ -t 1 ]; then
    GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
else
    GREEN=''; YELLOW=''; NC=''
fi

CLAUDE_HOME="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SKILLS_DIR="$CLAUDE_HOME/skills"
AGENTS_DIR="$CLAUDE_HOME/agents"

echo ""
echo -e "${YELLOW}This removes the MarketKit skills and agents from:${NC}"
echo "  $SKILLS_DIR"
echo "  $AGENTS_DIR"
echo ""

if [ -t 0 ] && [ "${1:-}" != "-y" ] && [ "${1:-}" != "--yes" ]; then
    read -r -p "Continue? (y/N): " REPLY
    case "$REPLY" in
        [Yy]*) ;;
        *) echo "Cancelled."; exit 0 ;;
    esac
fi

echo ""

# Remove skills
SKILLS=("market" "market-audit" "market-copy" "market-emails" "market-social" "market-ads" "market-funnel" "market-competitors" "market-landing" "market-launch" "market-proposal" "market-report" "market-report-pdf" "market-seo" "market-brand")
for skill in "${SKILLS[@]}"; do
    if [ -d "$SKILLS_DIR/$skill" ]; then
        rm -rf "${SKILLS_DIR:?}/$skill"
        echo -e "  ${GREEN}✓${NC} Removed skill: $skill"
    fi
done

# Remove agents
AGENTS=("market-content" "market-conversion" "market-competitive" "market-technical" "market-strategy")
for agent in "${AGENTS[@]}"; do
    if [ -f "$AGENTS_DIR/$agent.md" ]; then
        rm "$AGENTS_DIR/$agent.md"
        echo -e "  ${GREEN}✓${NC} Removed agent: $agent"
    fi
done

echo ""
echo -e "${GREEN}MarketKit uninstalled.${NC}"
echo -e "${YELLOW}Restart Claude Code for the change to take effect.${NC}"
echo ""

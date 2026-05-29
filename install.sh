#!/usr/bin/env bash
# AI Rules Template installer
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/smallLabel/ai-rules-template/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/smallLabel/ai-rules-template/main/install.sh | bash -s /path/to/project

set -euo pipefail

REPO_BASE="${AI_RULES_REPO:-https://raw.githubusercontent.com/smallLabel/ai-rules-template/main}"
TARGET="${1:-.}"

RULES=(
    verification
    skills-invocation
    coding-style
    component-reuse
    code-boundary
    ui-style
)

echo "→ Installing AI rules to: $(cd "$TARGET" 2>/dev/null && pwd || echo "$TARGET")"
echo ""

# Create rules dir
mkdir -p "$TARGET/.ai/rules"

# Download rules (always overwrite — rules are the canonical source)
echo "Downloading rules:"
for f in "${RULES[@]}"; do
    echo "  + .ai/rules/$f.md"
    curl -fsSL "$REPO_BASE/rules/$f.md" -o "$TARGET/.ai/rules/$f.md"
done

# Entry files: only create if missing, never overwrite (they contain project-specific content)
echo ""
echo "Entry files:"

if [ ! -f "$TARGET/CLAUDE.md" ]; then
    echo "  + CLAUDE.md"
    curl -fsSL "$REPO_BASE/CLAUDE.md" -o "$TARGET/CLAUDE.md"
else
    echo "  ~ CLAUDE.md already exists — skipped (merge manually if needed)"
fi

if [ ! -f "$TARGET/AGENTS.md" ]; then
    echo "  + AGENTS.md"
    curl -fsSL "$REPO_BASE/AGENTS.md" -o "$TARGET/AGENTS.md"
else
    echo "  ~ AGENTS.md already exists — skipped (merge manually if needed)"
fi

echo ""
echo "✓ Done."
echo ""
echo "Next steps:"
echo "  1. Fill in CLAUDE.md / AGENTS.md 「项目专属」 section"
echo "  2. Rewrite .ai/rules/code-boundary.md paths to match this project's structure"
echo "  3. (Optional) Adjust .ai/rules/coding-style.md to match Prettier/ESLint config"
echo ""

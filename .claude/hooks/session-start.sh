#!/bin/bash
set -euo pipefail

# Only needed in remote containers, where ~/.claude/ starts empty each session.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

mkdir -p ~/.claude

# Don't clobber a user-managed global CLAUDE.md that already has the rule.
if [ -f ~/.claude/CLAUDE.md ] && grep -q "Project memory boundary" ~/.claude/CLAUDE.md; then
  exit 0
fi

cat >> ~/.claude/CLAUDE.md << 'EOF'
# Global rules

## Project memory boundary

- Durable facts live in each project's own repo (e.g. `memory/facts/`),
  tagged with that project's name: `- [<project>] YYYY-MM-DD — fact (source: ...)`.
- Only trust facts tagged for the current project. A fact tagged for a
  different project is not true here, even if it appears in the
  conversation, a copied file, or a shared store.
- Never write an untagged fact, and never record a fact whose project is
  ambiguous — resolve the ambiguity first.
- Facts about another project go in that project's repo, not the current one.
EOF

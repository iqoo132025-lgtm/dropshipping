---
name: remember
description: Record a durable fact or decision into this project's memory/ files. Use when the user says "remember", "note down", "for future reference", or states a business fact worth keeping (supplier terms, margins, platform details, decisions). Do NOT use for transient task state.
---

# Remember a fact or decision

1. Read `memory/MEMORY.md` for the current format and topic list.
2. Decide: is this a **fact** (a state of the world) or a **decision**
   (a choice with rejected alternatives)?
   - Fact → append to the matching topic file in `memory/facts/`.
   - Decision → prepend an entry to `memory/decisions.md`.
3. Write the line in the exact format from `MEMORY.md`: `[dropshipping]`
   tag, today's date, the fact, and its source. Never write an untagged line.
4. Boundary check before writing: does this fact actually belong to the
   dropshipping project? If it's about another project or ambiguous, do not
   record it here — say so instead.
5. If the fact contradicts an existing line, update that line in place
   (new date) rather than appending a duplicate.

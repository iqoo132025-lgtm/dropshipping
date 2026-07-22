# Project: dropshipping

This file is always loaded. Keep it under ~40 lines — anything that isn't
needed on every single turn belongs in a skill or in `memory/`.

## What this project is

Dropshipping business tooling and records. (Replace this line with a one-
sentence description of the actual stack/store once code lands.)

## Context loading rules

- **This file**: project identity + pointers only. Do not accumulate facts here.
- **`.claude/skills/`**: task-specific instructions, loaded only when their
  trigger matches. Add a skill instead of growing this file.
- **`memory/`**: durable facts and decisions. Read `memory/MEMORY.md` before
  recording or recalling any fact.

## Project boundary

Everything in this repo is scoped to project **`dropshipping`**.

- Every fact written into `memory/` MUST carry the `[dropshipping]` tag
  (format defined in `memory/MEMORY.md`).
- Never record facts about other projects here. If a fact belongs to another
  project, it goes in that project's repo — not in this one, not untagged.
- When recalling facts in a multi-project conversation, only treat
  `[dropshipping]`-tagged facts as true for this project.

## Pointers

- Fact format and scope rules: `memory/MEMORY.md`
- Business facts by topic: `memory/facts/`
- Decision log: `memory/decisions.md`

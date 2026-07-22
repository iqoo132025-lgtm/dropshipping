# Memory protocol — project `dropshipping`

Rules for writing and reading durable facts. The point of this file is the
boundary: every fact knows which project it belongs to, so multiple projects
never bleed into each other.

## Fact format

One fact per line, in the topic file it belongs to under `facts/`:

```
- [dropshipping] YYYY-MM-DD — <fact> (source: <where this came from>)
```

Example:

```
- [dropshipping] 2026-07-22 — Primary supplier for phone cases is Acme Ltd, 12-day lead time (source: supplier email thread)
```

- **`[dropshipping]` tag** — mandatory on every line, even though the repo
  implies it. Tags are what keep facts safe when files get copied, quoted
  into a conversation alongside another project, or merged into a shared
  memory store. An untagged fact is an unscoped fact; do not write one.
- **Date** — when the fact was recorded. Facts age; the date lets a reader
  decide whether to re-verify instead of trusting silently.
- **Source** — where the fact came from, so it can be re-checked.

## Scope rules

1. Only `[dropshipping]` facts live in this repo. A fact about another
   project goes in that project's own memory — never here, never untagged.
2. When answering questions about this project, ignore any fact tagged with
   a different project, even if it appears in the conversation.
3. If a fact's project is ambiguous, do not record it until the ambiguity is
   resolved. Ambiguous facts are how projects bleed.

## Updating facts

- A fact that changed: edit the line in place, update the date. Do not keep
  both versions in `facts/` — stale duplicates are worse than no fact.
- A fact that was wrong: delete it. If the correction matters, note it in
  `decisions.md` with the reason.
- A decision (something chosen, with alternatives rejected) goes in
  `decisions.md`, not `facts/` — decisions need their "why" preserved.

## Topic files

Keep `facts/` split by topic so a task only needs to read the file it's
about — same lazy-loading logic as skills. Current topics:

- `facts/suppliers.md` — suppliers, lead times, pricing terms, contacts
- `facts/products.md` — catalog, margins, SKUs, listing status
- `facts/operations.md` — store platform, payments, shipping, tooling

Add a new topic file when a topic accumulates ~5+ facts; update this list
when you do.

---
name: Commit Message Suggestions
description: Commit message suggestion format and per-step list. Load when about to suggest a commit at the end of a step.
---

# Commit Message Suggestions

Suggest a commit message at the END OF EACH TASK (one logical change) — not once per session.

- After every completed step (each distinct change: a feature added, a file edited,
  a bug fixed, a refactor), immediately output ONE suggestion list covering only
  the files that step changed.
- If a task spans multiple steps, output one list per step. Never collapse them
  into a single list at the end.
- Prefix the message with one of: `update:`, `new:`, `add:`, `feat:`, `fix:`,
  `refactor:` — pick the one that best fits that step.
  - `feat:` — new feature or functionality
  - `fix:` — bug fix or error correction
  - `update:` — modifying existing code, config, or dependencies
  - `new:` — adding new files or resources
  - `add:` — adding content to existing files (docs, tests, comments)
  - `refactor:` — restructuring code without changing behavior
- Keep the summary short and imperative (e.g. `feat: add fuzzy finder to config`).
- Format: commit message on its own line, then one `-` bullet per changed file
  path (no `git add` prefix); lists only files changed in that step.
- Output raw markdown — do NOT wrap the suggestion in a code fence.
- Do not run `git commit`. Ask the user whether they want to commit themselves
  or have you run it.
- One task = one logical change = one commit. If a session completed several
  unrelated tasks, output a separate list per task — never combine them into a
  single commit, even if they touched the same files. Small, single-purpose
  commits are easier to review and revert than one large commit covering
  several tasks.

```
update: sample commit view
- file 1
- file 2
```

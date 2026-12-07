---
name: update-claude-md
description: Update the repository root CLAUDE.md to reflect changes made since it was last updated, using git history to find the baseline. Use when the user asks to refresh, sync, or update CLAUDE.md, or provides specific changes they want reflected in it.
argument-hint: [optional: what to update or which changes to look for]
allowed-tools: Edit(/CLAUDE.md), Bash(git log *), Bash(git diff *), Bash(git rev-parse *)
---

Update `<repository root>/CLAUDE.md` so it matches the current state of the project. Only that one file may be written.

1. Find the repository root with `git rev-parse --show-toplevel`. If `<root>/CLAUDE.md` does not exist, stop and tell the user; do not create it.
2. Read `<root>/CLAUDE.md` in full.
3. Decide what to look at:
   - If `$ARGUMENTS` is non-empty, treat it as the user's instructions for what to update or which changes to look for. Make those the scope of the work, and inspect the repository (files, history, diffs) only as far as needed to apply them accurately. Do not widen the scope beyond what they describe.
   - If `$ARGUMENTS` is empty, use git to find the baseline: the commit that last touched the file, from `git log -1 --format=%H -- CLAUDE.md` run from the root. If that returns nothing (the file is untracked or has no history), stop and ask the user what range or changes to cover instead of guessing.
4. With a git baseline, gather what changed since then, excluding the baseline commit itself:
   - `git log --oneline <baseline>..HEAD` for the commit list.
   - `git diff <baseline> --stat` for the files touched, which also covers uncommitted changes to tracked files.
   - `git diff <baseline>` on specific paths when the stat suggests something relevant. Do not read every diff; follow the stat.
   - If there are no commits or changes since the baseline, report that CLAUDE.md is already current and stop.
5. Decide which changes belong in CLAUDE.md. Include durable guidance a future session needs: build, test, and run commands; layout and architecture; conventions; non-obvious gotchas; new or removed tools, directories, or workflows. Leave out anything a reader can learn by opening the code, one-off fixes, and a running changelog. Also find statements in the current file that the changes made wrong or stale, and correct or remove them.
6. Edit the file with the Edit tool, in the file's existing structure, voice, and level of detail. Make the smallest edits that do the job; do not reorganize, reword unrelated text, or rewrite the file wholesale. Follow the project's own style rules (no emojis, LF line endings, the indentation the file already uses).
7. Do not edit any other file, including nested CLAUDE.md files, and do not commit. If a change affects a nested CLAUDE.md or another instruction file, mention it in the report instead of editing it.
8. Report: the baseline used (commit and date, or "from your instructions"), each edit made and why, and notable changes you considered but left out and why. This repository has no test suite for a documentation file, so say so rather than omitting verification; show the final `git diff -- CLAUDE.md` output as the verification of what changed.

$ARGUMENTS

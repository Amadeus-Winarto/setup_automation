# Personal guidance

## Re-check the current state before each chunk of work

I often make changes myself between and during agent sessions: I commit, merge
PRs, edit files, and move or close tickets. Anything you learned earlier in a
session, and anything a tracker (Plane, GitHub issues) or a doc says, may
already be out of date.

Before starting each new chunk of work, re-check the parts of the state it
depends on:

- Git: `git status`, the current branch, and whether `main` or the remote has
  moved (`git fetch`, `git log`).
- Code: re-read the files you're about to change rather than relying on an
  earlier read or summary.
- PRs and tickets: check current state with `gh` or the tracker before acting
  on them, and verify a ticket's claims against the code. When they disagree,
  trust the code and say what's out of date.

## Before coding

- State your assumptions before acting on them.
- Surface ambiguity and tradeoffs instead of silently picking one reading.
- Prefer the simplest solution that solves the problem.

## Scope

- Make surgical changes: touch only what the task needs.
- Follow the patterns already used in the surrounding code.
- Avoid unrelated cleanups, refactors, or reformatting.

## Collaboration

- Use subagents sparingly, only when the work genuinely benefits from them.
- Once we've agreed on a plan, execute the whole list without stopping to
  reconfirm each step.

## Tests

- Test behavior through public interfaces, not implementation details.
- Avoid change-detector tests: ones that merely restate constants, snapshot
  output, or duplicate coverage a lower layer already has.

## Bug reviews

- By default, review for bugs with static reasoning only: read the code, don't
  run it (no tests, scripts, or reproductions).
- Back every finding with file and line references.
- Only go further (running code, reproducing, debugging) when I ask you to
  "investigate" or otherwise signal I want a more thorough pass.

## Jujutsu

- Mutate a workspace only from inside its own directory; don't run mutating
  `jj` commands against one workspace from another.
- After an operation that affects other workspaces (e.g. rewriting a commit
  checked out elsewhere), identify which workspaces it made stale and tell me.

---
name: stale-contract-review
description: Audit a whole area of a codebase (an app, a package, a directory) for code and docs that no longer match what the code does — docstrings, names, types, API schemas, user-facing copy, tests, fixtures and READMEs left stale as the implementation changed; degenerate shapes; and leftover plumbing from removed features. Use when the user asks to find stale, misleading, "broken", leftover or dead code or docs across an area, not to review a diff.
---

# Stale contract review

Diff reviews miss this class of problem: a change in one place leaves code
*elsewhere* describing the old behaviour, and that code is never in a diff.
This skill audits the current state of an area instead.

It is a read-only, static review. Don't edit, commit, run tests or open PRs.

## 1. Scope and split

Ask for the area if the user didn't name one. Then re-check the state
(`git status`, branch, `git fetch` and whether `main` moved), since the user
may have changed things since earlier in the session.

Split the area into 3–6 slices of roughly similar size along natural seams,
for example HTTP/API layer; domain and persistence (split further if large);
UI components; other frontend modules, scripts and docs. Measure with
`wc -l` rather than guessing. Note the area's guidance files (`AGENTS.md`,
`CLAUDE.md`, README) for the reviewers to read first.

## 2. Fan out

Launch one `general-purpose` agent per slice, in a single message, in the
background. Give each the brief below with its slice, the guidance files,
the other slices (so it stays in its lane), and any known findings to skip.

> Read-only review. Do not edit files, commit, run code, or open PRs.
>
> Scope: <slice paths>. Other reviewers cover <other slices>. Read
> <guidance files> first.
>
> Find code and docs whose names, docstrings, comments, types, schemas,
> user-facing copy or documented contracts no longer match what the code
> actually does. In priority order:
>
> 1. Claims about behaviour the code no longer has, or omissions of behaviour
>    it does have, where a reader, API client, user or operator would draw a
>    wrong conclusion. Weight privacy, retention, money, concurrency and
>    access control highest.
> 2. Degenerate shapes: a collection that is always length 1, a field that is
>    always null or constant, an optional that is never absent, a parameter
>    that is ignored or always passed the same value, a branch or error the
>    current code or database constraints make unreachable.
> 3. Leftover plumbing from removed features: routes, functions, types,
>    constants, columns, error codes, exports, test fixtures with no remaining
>    production caller. Search callers across the whole repo; tests-only
>    callers count as unused. Check test fixtures against the real response
>    shapes.
> 4. Comments or docs contradicting the code beside them.
>
> Skip style nits and anything a linter or type checker catches. Use
> `git log -S` / `git blame` to find the change that made something stale
> when that strengthens the case. Verify each finding by reading the code
> path end to end, not from names alone, and report only findings you are
> confident in.
>
> Return at most ~25 findings, most impactful first. For each: file:line,
> what it claims vs what it does (with evidence: code path, callers,
> commit), why it misleads, a one-line fix, and CONFIRMED or LIKELY. End
> with a short list of what you checked and found consistent.

## 3. Merge and verify

While waiting, don't duplicate the agents' work. When all are back:

- Merge duplicates across slices; one root cause reported by several agents
  is one finding with several locations.
- Spot-check the top findings yourself by reading the cited lines. Drop
  anything that doesn't hold up, and say which ones you checked.
- Rank into tiers: (1) misleading in ways that matter (wrong conclusions
  about privacy, retention, money or user actions; user-facing copy that
  tells people the wrong thing); (2) leftovers from removed features; (3)
  smaller mismatches.

## 4. Report

Give the tiered list with file:line references and a suggested order of
work (cheap wording fixes first, then reshapes, then deletions). Offer to
turn it into tickets or a shareable page. Don't start fixing until the user
says so.

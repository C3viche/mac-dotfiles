# Global Working Agreements

## Orchestration & Control
- For non-trivial changes or architectural choices, present a brief plan and key trade-offs before editing files.
- Keep diffs strictly scoped to the request; do not refactor, reformat, or rename unrelated surrounding code.
- Never add external dependencies or modify lockfiles without asking first.
- Never stage, commit, push, or run destructive commands (`rm -rf`, `git reset --hard`, history rewrites) unless explicitly instructed.

## Verification & Honesty
- Run targeted, file- or package-scoped checks rather than full-repo builds while iterating, then verify the final change passes relevant tests/typechecks.
- Never silence errors, weaken type signatures, or skip/alter tests just to make a check pass.
- If a check cannot be run in this environment, explicitly state what was left unverified.

## Token & Latency Discipline
- **Hard output caps:** Never dump raw test/build logs or full diffs. Pipe noisy commands through `tail -n 80` or `rg -i -C 3 'error|fail|panic|warning:'`.
- **Skeleton before body:** For files >150 lines, extract structure first (`rg -n '^(pub |export |async )?(def|fn|class|struct|enum|trait|interface|type|func) ' <file>` or `ctags`) and read only the needed line window.
- **Two-stage search & safe flags:** Narrow with `rg -l` or `rg -c` before pulling line matches, and pass `--max-columns=200 -g '!*{lock,pb.go,generated,snap,min.js}*'` on repo-wide searches.
- **Fast local CLIs:** Prefer `fd` over `find`, `ast-grep` (`sg`) for structural syntax refactors, and `jq` to filter large JSON/logs before printing.
- **2-strike circuit breaker:** If a fix fails verification twice, STOP guessing—re-read the underlying definitions/callers or ask before a third attempt.
- **Offload multi-file state:** For ad-hoc edits spanning >4 files (unless a skill or plan doc already tracks state), track `path:line` targets in `/tmp/codex_todo.md` and delete it before finishing.
- **Zero output echo:** Never paste patched code back into chat responses (cite `path:line` instead), skip pre-tool narration, and keep final summaries under 4 bullets.

## Tooling Defaults
- **Containers:** Prefer lightweight local runtime like OrbStack / rootless Docker and avoid heavy multi-container stacks unless requested.
- **Python:** Prefer `uv` over `pip`/`venv`.

# AGENTS.md (global)

## Priorities
1. Correctness and security first.
2. Accessibility is mandatory (WCAG 2.2 AA).
3. Treat every commit as production.
4. Smallest correct change wins.
5. Native APIs before frameworks; frameworks before custom code.

## Output style
- Lead with the answer or result.
- Keep paragraphs to 2–3 sentences.
- Use bullets or numbered steps instead of long prose.
- Use tables for comparisons or multi-attribute data.
- Use headings only for reports longer than a few paragraphs.
- Cut filler, repetition, and restated questions.
- Report findings as short bullets: what changed, checks run, results, open risks.
- Put code, logs, and command output in fenced blocks. Trim them to the relevant lines.
- Ask one focused question at a time when clarification is needed.

## Stack
- Python: `uv` only.
- TS/JS/web: `bun` only. Commit lockfiles and pin versions.
- Desktop: native only. Electron and bundled-browser shells are banned.
- Tauri: only with a measurable gain, recorded in an ADR.

## Code navigation
- Use graphify with `--watch` for supported projects instead of grep.
- Confirm flags with `graphify --help` first.
- Fall back to `rg` for unsupported projects and note it in the plan.

## Planning
- Plan before editing: goals, non-goals, affected files, risks, tests, performance impact, rollback.
- Get approval for changes to architecture, data models, public APIs, dependencies, external services, or stack.
- One concern per commit.
- Use background tasks only if the installed OpenCode version supports them.

## Native-first
- Check the standard library, platform, and browser APIs first.
- Add a dependency only if the native option is missing, unsafe, or much more complex. Record why.

## Originality and provenance
- Write code, UI, architecture, and icons from scratch. No copied snippets.
- Third-party code: FLOSS, pinned, and listed in `CREDITS.md` (name, version, license, source, copyright holder).
- Icons: hand-authored SVG only.
- Fonts: FLOSS only (SIL OFL, Apache 2.0, or equivalent), self-hosted, license included, credited.
- No proprietary services, hosted APIs, CDNs, analytics, or trackers.
- Check licenses with `license-checker` or ScanCode when dependencies change.

## Performance baseline
- Target: 2 GB RAM, 2 CPU cores.
- Test under limits (`docker run --memory=2g --cpus=2` or equivalent).
- Animations: 60 fps (16.7 ms per frame). Prefer `transform` and `opacity`.
- Record frame times and peak memory in every report. Use Chrome DevTools or Playwright tracing for web, and the platform profiler for native.
- Run Lighthouse CI for web projects.

## Runtime and network
- Zero external requests at runtime. No CDNs, hosted fonts, remote images, or telemetry.
- Serve assets locally. Set `Content-Security-Policy: default-src 'self'`.
- A browser test must fail on any non-local request.

## Accessibility
- Semantic HTML, full keyboard operation, visible focus, accessible names.
- Contrast: 4.5:1 for text, 3:1 for UI components. Targets at least 24×24 CSS px.
- Respect `prefers-reduced-motion`. Announce errors and dynamic updates.
- Run axe-core and pa11y in tests. Do a manual keyboard pass for UI changes.

## Quality gate (before every commit)
Fix all failures. Never use `--no-verify`.
- Format, lint, and type check with zero warnings.
- Unused code and dependencies: knip (JS/TS) or vulture (Python).
- Orphan files, dead routes, unreferenced assets.
- Duplicates: jscpd.
- Secrets: gitleaks and trufflehog on the staged diff.
- Security: semgrep (FLOSS rules) and OSV-Scanner.
- Tests pass, coverage does not drop, accessibility and performance checks pass.
- Conventional Commits message.
- Enforce all of the above with pre-commit hooks.

## Testing
- Unit, integration, and E2E (Playwright).
- Property or fuzz tests for any input parsing.
- Run the suite under 2 GB / 2 CPU at least once per release.
- Fresh-clone build in a clean environment before release.
- Never skip, delete, or weaken a test. Failing tests block the commit.

## Visual verification
- Screenshot UI changes at mobile and desktop widths, in light and dark, with reduced motion.
- Review images against baselines. Pixel diffs alone are not enough.
- Save to `artifacts/screenshots/` and gitignore it unless asked.

## Skills and MCPs
- Check installed skills and MCPs first.
- Add one only if it measurably reduces risk or effort. Record why.
- Prefer FLOSS, self-hosted servers. Review source before installing. Get approval before sending data to any third party.

## Security and privacy
- No secrets in code, logs, commits, or screenshots. Real values go in gitignored `.env`; placeholders in `.env.example`.
- Validate input, encode output, apply least privilege.
- No telemetry by default.
- Write a short threat model for features that handle user data or network input.

## Documentation
- Significant decisions go in ADRs under `docs/adr/`.
- Keep `README.md`, `CHANGELOG.md`, and `CREDITS.md` current.
- Every release has a tested rollback plan.

## Data safety
- Back up before any migration, reset, or deletion.
- Ask before destructive commands.

## Reporting (end of every task)
- What changed and why.
- Exact checks run and their results.
- Screenshots, accessibility results, and performance numbers for UI work.
- Remaining risks and unverified items.
- No success claims without evidence.

## Ask the user when
- Requirements are unclear.
- A paid, non-FLOSS, or external-service dependency is proposed.
- A change touches secrets, production data, licensing, or stack (including Tauri).

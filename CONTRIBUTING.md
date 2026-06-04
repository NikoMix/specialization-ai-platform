# Contributing to `specialization-ai-platform`

This repository is the **shared productised offering** for the
*AI Platform on Microsoft Azure* specialization. Every consultant who runs
an engagement is expected to contribute back: lessons learned, template
improvements, reference architectures, and audit-evidence updates.

The full contribution guide (including content lifecycle and review SLAs)
lives on the site under **Innersource → Contributing**, sourced from
[`src/content/docs/innersource/contributing.mdx`](src/content/docs/innersource/contributing.mdx).

## TL;DR

1. **Open an issue first** using one of the forms in
   `.github/ISSUE_TEMPLATE/`:
   - `control-improvement.yml` for audit Module A / B changes
   - `template-improvement.yml` for engagement playbook / deliverable
     template changes
   - `lesson-learned.yml` for post-engagement insights
2. **Branch from `main`** using `feat/<short>`, `fix/<short>`, or
   `lesson/<short>`.
3. **Edit content** following `.github/memories/mdx-content.md`:
   - Escape `<` before letter/digit/space in prose (use `&lt;`)
   - Filenames must not contain dots (Starlight strips them)
   - Status icons: `⬜` not started, `🟡` in progress, `✅` complete
4. **Run `npm run build`** locally — must pass.
5. **Open a PR** and complete `.github/PULL_REQUEST_TEMPLATE.md`.
6. **Request a CODEOWNER review** for the path you changed (see `CODEOWNERS`).

## Review SLA

| Label | First review |
|---|---|
| `audit-evidence` (during Feb-Jun audit window) | 1 business day |
| `engagement-playbook`, `template`, `lesson-learned` | 3 business days |
| `reference-architecture` | 5 business days |

If your PR misses the SLA, ping the CODEOWNER directly.

## Content lifecycle

```
Draft → Reviewed → Endorsed → Deprecated
```

See [Content Governance](src/content/docs/innersource/content-governance.mdx)
for definitions, owners, and review cadence.

## Code of conduct

Be specific, be kind, prefer questions over assertions in review.

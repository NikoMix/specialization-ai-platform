# AI Platform on Microsoft Azure — Specialization

> Engagement toolkit for Microsoft partners pursuing the **AI Platform on Microsoft Azure Specialization** audit (checklist V1.8.1, active Jan 1 – Jun 30, 2026).

---

## 🎯 Purpose

This repository gives consultants a structured, step-by-step engagement framework to guide partner organisations through the AI Platform on Microsoft Azure Specialization audit. It includes:

- **GitHub Issues** as the primary engagement task board — one issue per control with evidence checklists
- **Documentation site** (Astro/Starlight) with detailed evidence guidance for each control
- **Engagement Agent** — an AI assistant that guides consultants through the process
- **Automated issue creation** — recreates audit issues each year, aligned to your audit cycle

---

## 🚀 Getting Started

This repo is a **GitHub Template**. Click **"Use this template"** (not Fork) to create your own copy.

### 1. Use this template

Click **Use this template → Create a new repository** and choose your GitHub organisation.

### 2. Set your site URL

In `astro.config.mjs`, the site URL is read from the `ASTRO_SITE` environment variable.
Add it as a **repository variable** (not a secret):

- Go to your repo → **Settings → Secrets and variables → Actions → Variables**
- Add variable `ASTRO_SITE` = `https://YOUR_ORG.github.io/YOUR_REPO_NAME`

Optionally also add `ASTRO_GITHUB_URL` = `https://github.com/YOUR_ORG/YOUR_REPO_NAME`.

### 3. Enable GitHub Pages

Go to your repo → **Settings → Pages → Source** → select **GitHub Actions**.

### 4. Create the engagement issues

Go to **Actions → Create Audit Engagement Issues → Run workflow**.

Enter the year of the next audit (e.g. `2026`). This creates 15 labelled issues (1 pre-qualification gate + 7 Module A + 7 Module B controls) and a milestone.

### 5. Done

- Issues appear as your engagement task board 📋
- The documentation site deploys automatically on push to `main` 🌐
- Use the Engagement Agent for guided assistance 🤖

---

## 🤖 Engagement Agent

This repo ships with a **GitHub Custom Agent** — a purpose-built Copilot agent that knows every audit control, evidence requirement, and common blocker for this specialization.

### Using the Engagement Agent on GitHub.com

1. Go to **github.com/copilot** (or open Copilot in your repo)
2. Click the agent selector dropdown
3. Choose **Engagement Agent**
4. Ask anything:

> *"What should we work on first?"*
> *"What evidence do we need for B.2.1?"*
> *"Do we have to complete the TAGA assessment?"*
> *"How many unique customers are required for Module B controls?"*

The agent reads the repository documentation and open GitHub Issues to give you contextual, step-by-step guidance.

### Using the Engagement Agent in VS Code

The agent is also available in **VS Code Copilot Chat** once the repo is open — select it from the agent dropdown in the Copilot Chat panel.

### Assigning the agent to an issue

You can assign the Engagement Agent to a GitHub Issue directly — it will read the control checklist, search the docs, and prescribe the next action.

The agent profile is defined in [`.github/agents/engagement-agent.agent.md`](.github/agents/engagement-agent.agent.md).

---

## 📅 Annual Audit Cycle

The `Create Audit Engagement Issues` workflow runs automatically on a **schedule** (default: March 1st each year) to create a fresh set of issues for the next audit cycle. The V1.8.1 checklist is active Jan 1 – Jun 30, 2026; the V1.9 preview is published for partner review. Confirm which version is in force on your audit date from Partner Center.

To adjust the schedule to match your audit timing:
- Open `.github/workflows/create-issues.yml`
- Change the cron month: `0 9 1 **3** *` → your audit month + 9

---

## 🖥️ Local Development

```bash
npm install
npm run dev
```

---

## 📁 Structure

```
├── .github/
│   ├── agents/
│   │   └── engagement-agent.agent.md  # GitHub Custom Agent definition
│   ├── memories/mdx-content.md        # MDX authoring rules for control pages
│   ├── scripts/create-issues.sh       # Issue creation script
│   └── workflows/
│       ├── deploy.yml                  # Build & deploy to GitHub Pages
│       └── create-issues.yml           # Annual issue creation
└── src/content/docs/
    ├── index.mdx / overview.mdx / requirements.mdx / audit-process.mdx
    ├── evidence-tracker.mdx / faq.mdx
    ├── module-a/                    # Controls A.1.1 – A.3.3 (Azure Essentials Cloud Foundation)
    └── module-b/                    # Controls B.1.1 – B.4.2 (AI Platform workload)
```

---

## 📄 License

Content is provided for partner enablement purposes. Refer to your Microsoft Partner Agreement for usage terms.

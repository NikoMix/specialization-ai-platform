#!/usr/bin/env bash
# create-issues.sh
# Creates all audit engagement issues for the AI Platform on Microsoft Azure
# Specialization (V1.8.1 checklist). Skips any issue whose title already exists
# (open or closed) under this cycle's label to avoid duplicates across re-runs.
#
# Environment variables expected:
#   GH_TOKEN     - GitHub token with issues:write permission
#   CYCLE_LABEL  - e.g. "audit-2026"
#   MILESTONE    - milestone title (e.g. "Audit 2026") — passed by title for safety
#   REPO         - owner/repo

set -euo pipefail

# ─── helpers ──────────────────────────────────────────────────────────────────

create_issue() {
  local title="$1"
  local labels="$2"
  local body="$3"

  # Dedup check: list all issues with this cycle's label and compare titles locally.
  # Avoids the Search API (which can return stale or filtered results on private repos).
  local existing
  existing=$(gh issue list \
    --repo "$REPO" \
    --state all \
    --label "$CYCLE_LABEL" \
    --limit 200 \
    --json title \
    --jq "[.[] | select(.title == \"$title\")] | length")

  if [ "${existing:-0}" -gt 0 ]; then
    echo "⏭  Skipping (exists): $title"
    return
  fi

  gh issue create \
    --repo "$REPO" \
    --title "$title" \
    --label "$labels" \
    --milestone "$MILESTONE" \
    --body "$body"

  echo "✅ Created: $title"
}

# ─── Pre-Qualification Gate ───────────────────────────────────────────────────

create_issue \
  "🎯 Pre-Qualification Gate" \
  "pre-qualification,$CYCLE_LABEL" \
  "## Pre-Qualification Gate

Confirm all pre-qualification requirements are met in **Partner Center** before requesting the audit.
Once every checkbox is ticked, close this issue and proceed to request the audit.

📖 [Full requirements guide](../../src/content/docs/requirements.mdx)

---

### 1 – Solutions Partner designation

- [ ] Active **Solutions Partner for Data & AI (Azure)** confirmed in Partner Center
- [ ] Screenshot of active designation exported from Partner Center → Overview → Membership

### 2 – ACR thresholds (Partner Center)

- [ ] Current AI Platform ACR thresholds confirmed in Partner Center → Insights → Azure Revenue
- [ ] ACR for the last 3 full months exported
- [ ] ACR figure verified with Microsoft PDM (data may lag 2–4 weeks)

### 3 – Certifications (Partner Center)

- [ ] Current required certifications + minimum unique-individual count confirmed in Partner Center
- [ ] Microsoft Learn transcripts collected per individual
- [ ] Certifications mapped to Partner Center MCIDs

### 4 – Customer diversity (DPOR / PAL / CSP)

- [ ] Current DPOR / PAL / CSP-linked customer count confirmed in Partner Center
- [ ] At least 3 unique customers identified for Module B's 3-customer evidence requirement

### 5 – Module A waiver decision

- [ ] Confirmed whether prior A+B audit Pass (within 2 years) applies
- [ ] OR confirmed whether AEMSP V1.9+ Module 3.A Pass (within 1 year) applies
- [ ] If waiver applies: emailed AzureAS@microsoft.com to confirm eligibility
- [ ] Final decision: auditing **Module B only** OR **Module A + B**

---
**Close this issue** when every pre-qualification gate is satisfied and the audit application has been submitted in Partner Center."

# ─── Module A ─────────────────────────────────────────────────────────────────

create_issue \
  "A.1.1 – Cloud & AI Adoption Business Strategy" \
  "module-a,$CYCLE_LABEL" \
  "## A.1.1 – Cloud & AI Adoption Business Strategy

Demonstrate a data-driven cloud & AI adoption strategy for 2 unique customers, using the required assessments.

📖 [Evidence guide](../../src/content/docs/module-a/1-1-cloud-ai-adoption-business-strategy.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] **FinOps Review** completed and output exported (REQUIRED for all Azure specializations)
- [ ] **Cloud Adoption Strategy Evaluator (CASE)** assessment completed and exported
- [ ] (Optional) Advisor Assessment included as supporting evidence
- [ ] Strategy report / presentation / documented plan capturing: customer's business needs, partner's personalised recommendations, recommendations for maximising cloud business value
- [ ] Business **AND** FinOps (Financial) outcomes both evidenced
- [ ] Project completed within the **last 12 months**
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A1.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A1.1\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "A.1.2 – Cloud & AI Adoption Plan" \
  "module-a,$CYCLE_LABEL" \
  "## A.1.2 – Cloud & AI Adoption Plan

Provide planning + tracking evidence for 2 unique customer cloud & AI adoption projects.

📖 [Evidence guide](../../src/content/docs/module-a/1-2-cloud-ai-adoption-plan.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] **Cost Management Report** with **Azure Pricing Calculator** output (REQUIRED)
- [ ] **DevOps Capability Assessment** report (or equivalent partner planning/tracking tool) (REQUIRED)
- [ ] Project completion within the **last 12 months** verifiable
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A1.2_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A1.2\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "A.2.1 – Security & Governance Tooling" \
  "module-a,$CYCLE_LABEL" \
  "## A.2.1 – Security & Governance Tooling

Demonstrate deployed governance/security tooling + security baseline for 2 customers.

📖 [Evidence guide](../../src/content/docs/module-a/2-1-security-governance-tooling.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] **Microsoft Defender for Cloud** baseline established (or documented 3P equivalent)
- [ ] **Cloud Adoption Security Review** assessment completed
- [ ] Findings mapped to remediation owners and dates
- [ ] Project completion within the **last 12 months** verifiable
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A2.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A2.1\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "A.2.2 – Well-Architected Workloads" \
  "module-a,$CYCLE_LABEL" \
  "## A.2.2 – Well-Architected Workloads

Demonstrate Architecture Center alignment + pre-deployment Well-Architected Review for 2 customers.

📖 [Evidence guide](../../src/content/docs/module-a/2-2-well-architected-workloads.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] **Azure Architecture Center** reference architecture identified and design aligned
- [ ] **Well-Architected Review** completed **PRE-deployment** with customer's name on export
- [ ] Solution architecture document showing how WAR findings influenced the production design
- [ ] Project completion within the **last 12 months** verifiable
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A2.2_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A2.2\`
- [ ] Pre-deployment timing for WAR is verifiable

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "A.3.1 – Repeatable Deployment (Azure Landing Zone)" \
  "module-a,$CYCLE_LABEL" \
  "## A.3.1 – Repeatable Deployment (Azure Landing Zone)

Demonstrate repeatable ALZ deployment using IaC + Azure Landing Zone Review for 2 customers.

📖 [Evidence guide](../../src/content/docs/module-a/3-1-repeatable-deployment.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] **ALZ approach** documented: Start small / Full ALZ conceptual / Alternative / Brownfield
- [ ] Repeatable deployment using **Bicep OR Terraform OR ARM** (pick one — not all three required)
- [ ] Template configures **Identity** (Microsoft Entra ID or equivalent)
- [ ] Template configures **Networking topology** (incl. hybrid via ExpressRoute / VPN Gateway when applicable)
- [ ] Template configures **Resource organisation** (tagging + naming standards)
- [ ] **Azure Landing Zone Review** completed showing multi-regional or multi-zone redundancy policy
- [ ] Deployment record / pipeline log proving the template was executed
- [ ] Project completion within the **last 12 months** verifiable
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A3.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A3.1\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "A.3.2 – Plan for Skilling (incl. TAGA)" \
  "module-a,$CYCLE_LABEL" \
  "## A.3.2 – Plan for Skilling

Provide a documented skilling plan + TAGA report for 2 customers.

📖 [Evidence guide](../../src/content/docs/module-a/3-2-plan-for-skilling.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] Skilling plan covering technical roles: IT Admins, IT Governance, IT Operations, IT Security (and AI-specific roles where applicable)
- [ ] **TAGA report** (Technical Assessment for Generative AI in Azure) — REQUIRED for AI Platform specialization
- [ ] Knowledge transfer resources mapped per role (Microsoft Learn paths, certifications)
- [ ] Customer-facing presentation OR planning document OR post-deployment documentation surfacing the skilling plan
- [ ] Project completion within the **last 12 months** verifiable
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A3.2_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A3.2\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "A.3.3 – Operations Management Tooling" \
  "module-a,$CYCLE_LABEL" \
  "## A.3.3 – Operations Management Tooling

Demonstrate operations tooling + sanitised security/compliance artefact for 2 customers.

📖 [Evidence guide](../../src/content/docs/module-a/3-3-operations-management-tooling.mdx)

---

### Evidence Checklist (per each of 2 unique customers)

- [ ] Deployed **at least one** of: Azure Monitor / Azure Automation / Azure Backup or Site Recovery (or 3P equivalent)
- [ ] Automated security/compliance checks via **GitHub Actions** / **Azure DevOps** / 3P tool integrated with Microsoft Security DevOps
- [ ] **At least one sanitised artefact** provided: security scan report / monitoring dashboard export / YAML pipeline + code scanning logs / SBOM / Azure Policy compliance snapshot
- [ ] Artefacts are PII-free, customer-IP-free, timestamped, and traceable to specific pipeline runs
- [ ] (Recommended) Azure Advisor **Reliability Review** used to identify/remediate
- [ ] Project completion within the **last 12 months** verifiable
- [ ] Repeated for a **second unique customer**

### Submission Readiness

- [ ] Files named per convention: \`A3.3_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module A / A3.3\`
- [ ] Sanitisation peer-reviewed before submission

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

# ─── Module B ─────────────────────────────────────────────────────────────────

create_issue \
  "B.1.1 – Portfolio Assessment" \
  "module-b,$CYCLE_LABEL" \
  "## B.1.1 – Portfolio Assessment

Comprehensive AI solution assessment for 3 unique customers; greenfield accepted; minimum 2 evidence artefacts per customer.

📖 [Evidence guide](../../src/content/docs/module-b/1-1-portfolio-assessment.mdx)

---

### Evidence Checklist (per each of 3 unique customers)

- [ ] Requirements analysis: AI vs. rules suitability documented
- [ ] Business needs: pain points, ROI, product fit, governance, security, budget, ethics/RAI
- [ ] Azure AI Solution Identification: use cases, infra, architecture, data needs, AI Ops & KPIs, model requirements, performance, roles, networking
- [ ] Data needs: classification & risk, sources, consumers documented
- [ ] Security & compliance: IAM, RBAC, encryption, industry/geo compliance documented
- [ ] **AI-Powered Apps assessment**: success criteria, data labelling, perf, container vs. host
- [ ] If Azure AI Search used: pricing/sizing/scaling + Push/Pull + advanced features (vector / scoring / synonyms / custom skills)
- [ ] (Optional) GenAI Readiness Assessment included if available
- [ ] (Optional) AI COE outputs included if available
- [ ] **Minimum 2 evidence artefacts** per customer from accepted documentation list
- [ ] Project completion within the **last 12 months** verifiable (greenfield accepted)
- [ ] Repeated for **3 unique customers**

### Submission Readiness

- [ ] Files named per convention: \`B1.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B1.1\`
- [ ] Customer names anonymised (Customer A / B / C)

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "B.2.1 – Solution Design (incl. RAI Standard V2 + Impact Assessment)" \
  "module-b,$CYCLE_LABEL" \
  "## B.2.1 – Solution Design

Solution design for 3 unique customers addressing assessment-phase requirements + RAI; greenfield accepted; minimum 2 design artefacts per customer.

📖 [Evidence guide](../../src/content/docs/module-b/2-1-solution-design.mdx)

---

### Evidence Checklist (per each of 3 unique customers)

- [ ] Design covers: User Roles, Data Source, Ingestion Engine, Data Storage, Encryption, Data Preparation
- [ ] **RAI Standard V2** acknowledgement (partner read & reviewed)
- [ ] **Customer Impact Assessment** completed using the Impact Assessment Template
- [ ] Design covers: Security (VNETs, private endpoints, RBAC), Sizing & performance, Monitoring, Cost control
- [ ] Design covers: Model/Algorithm/Service selection, Inferencing/Deployment (incl. transparency, explainability, bias)
- [ ] Design covers: Automation & DevOps (CI/CD), AI Architecture best practices
- [ ] **Minimum 2 design artefacts** per customer from accepted documentation list
- [ ] Project completion within the **last 12 months** verifiable (greenfield accepted)
- [ ] Repeated for **3 unique customers**

### Practice specialty (at least one demonstrated across the engagement)

- [ ] **A. Building & fine-tuning AI Models**: model fine-tuning + benchmarking + securing models with RAI
- [ ] **OR B. AI-powered Apps & Agents with AI Foundry SDK**: AI services pricing/cost; AI interface design; container deployment; cloud-native App design; Azure AI Search indexing + pipeline

### Submission Readiness

- [ ] Files named per convention: \`B2.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B2.1\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "B.2.2 – Azure Well-Architected Review of AI Workloads" \
  "module-b,$CYCLE_LABEL" \
  "## B.2.2 – Azure Well-Architected Review of AI Workloads

WAR or AI Assessment for 3 AI workloads, completing 2 pillars each.

📖 [Evidence guide](../../src/content/docs/module-b/2-2-well-architected-review.mdx)

---

### Evidence Checklist (per each of 3 AI workloads)

- [ ] WAR or **Azure WAR AI workload Assessment** completed with customer's name on export
- [ ] **Pillar 1** output exported
- [ ] **Pillar 2** output exported
- [ ] Workload confirmed to use **Azure AI services**
- [ ] Completion within the **last 12 months** verifiable
- [ ] Repeated for **3 AI workloads**

### Submission Readiness

- [ ] Files named per convention: \`B2.2_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B2.2\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "B.2.3 – Proof of Concept or Pilot (incl. Azure AI Foundry results)" \
  "module-b,$CYCLE_LABEL" \
  "## B.2.3 – Proof of Concept or Pilot

Completed PoC/pilot for 1 customer including Azure AI Foundry results; greenfield accepted; minimum 2 evidence artefacts.

📖 [Evidence guide](../../src/content/docs/module-b/2-3-proof-of-concept-or-pilot.mdx)

---

### Evidence Checklist (for 1 customer)

- [ ] Documented PoC **purpose**
- [ ] Documented **customer pain points** addressed
- [ ] Documented **success criteria** (defined up-front)
- [ ] Documented **intended benefits**
- [ ] Documented **results for Azure AI Foundry** (Azure OpenAI Service / Agent Service / etc.)
- [ ] At least one Azure AI Power Apps Service from B.1.1 included
- [ ] **Minimum 2 evidence artefacts** from: PoC/Pilot architecture diagrams / reference design blueprints / test plans + results / implementation docs / monitoring tool report
- [ ] Completion within the **last 12 months** (or explicit timeline rationale if extended)

### Submission Readiness

- [ ] Files named per convention: \`B2.3_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B2.3\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "B.3.1 – Deployment (Azure AI Foundry required)" \
  "module-b,$CYCLE_LABEL" \
  "## B.3.1 – Deployment

AI solution deployments in production for 3 customers; greenfield accepted; **Azure AI Foundry inclusion REQUIRED**; minimum 2 evidence artefacts per customer.

📖 [Evidence guide](../../src/content/docs/module-b/3-1-deployment.mdx)

---

### Evidence Checklist (per each of 3 unique customers)

- [ ] Deployment includes **Azure AI Foundry** (Azure OpenAI Service / Agent Service / hub & project / model evaluation)
- [ ] **Minimum 2 evidence artefacts** per customer from: Signed SOWs / Solution Design Document / Project Plan + deployment sequence / Architecture Diagrams / HLD + LLD / As-built Documentation
- [ ] Evidence covers the **entire sequence** (design → production deployment)
- [ ] Project completion within the **last 12 months** verifiable (greenfield accepted)
- [ ] Repeated for **3 unique customers**

### Submission Readiness

- [ ] Files named per convention: \`B3.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B3.1\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "B.4.1 – Service Validation and Testing (incl. post-deployment WAR)" \
  "module-b,$CYCLE_LABEL" \
  "## B.4.1 – Service Validation and Testing

Validation + testing + post-deployment WAR (Operational Excellence) for 3 customers; greenfield accepted.

📖 [Evidence guide](../../src/content/docs/module-b/4-1-service-validation-and-testing.mdx)

---

### Evidence Checklist (per each of 3 unique customers)

- [ ] Documentation of **testing & performance validation** covering: application design, monitoring, app performance management, code deployment, infrastructure provisioning, testing
- [ ] **Customer sign-off** that the implemented solution met expectations (documented)
- [ ] **Post-deployment WAR** export — **Operational Excellence pillar** (or AI Assessment workload), customer's name visible
- [ ] Process & approach for evaluating + improving architectural best practices documented
- [ ] Example of remediation applied per customer
- [ ] Project completion within the **last 12 months** verifiable (greenfield accepted)
- [ ] Repeated for **3 unique customers**

### Submission Readiness

- [ ] Files named per convention: \`B4.1_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B4.1\`
- [ ] WAR timing is verifiably post-deployment

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

create_issue \
  "B.4.2 – Post-Deployment Documentation" \
  "module-b,$CYCLE_LABEL" \
  "## B.4.2 – Post-Deployment Documentation

Post-deployment documentation + SOPs for BAU operations for 3 customers; greenfield accepted.

📖 [Evidence guide](../../src/content/docs/module-b/4-2-post-deployment-documentation.mdx)

---

### Evidence Checklist (per each of 3 unique customers)

- [ ] Architectural / design artefact reflecting the **as-built** state (Solution Design Doc / Project Plan + sequence / Architecture Diagrams with implementation plans / As-built Documentation)
- [ ] **Operating Procedures (SOPs)** for the BAU operations team covering: monitoring, incident response, cost monitoring, model lifecycle, security ops, customer support
- [ ] **Acceptance documentation** signed/dated by the customer
- [ ] AI-specific incident response procedures included in SOPs
- [ ] Project completion within the **last 12 months** verifiable (greenfield accepted)
- [ ] Repeated for **3 unique customers**

### Submission Readiness

- [ ] Files named per convention: \`B4.2_[DocumentType]_v[N].pdf\`
- [ ] Documents added to evidence package folder \`Module B / B4.2\`

---
**Close this issue** when all evidence is collected, named, and ready for auditor submission."

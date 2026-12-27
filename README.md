
# 🤖 AI Agent Identity Governance | Microsoft Entra Agent ID

![Microsoft Entra](https://img.shields.io/badge/Microsoft-Entra%20ID-0078D4?style=for-the-badge)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?style=for-the-badge)
![Microsoft Graph](https://img.shields.io/badge/Microsoft-Graph-0078D4?style=for-the-badge)
![AI IAM](https://img.shields.io/badge/AI-Identity%20Security-purple?style=for-the-badge)
![NHI](https://img.shields.io/badge/Non--Human-Identities-orange?style=for-the-badge)
![IGA](https://img.shields.io/badge/Identity-Governance-green?style=for-the-badge)

---

## 📌 Project Overview

Designed and implemented an AI agent identity governance lab for Velvet Soul Records, a fictional enterprise adopting AI agents to support its financial operations.

Using Microsoft Entra Agent ID, Microsoft Graph, and PowerShell, I provisioned, inventoried, and governed Non-Human Identities (NHIs), establishing ownership and sponsorship accountability, automated discovery, risk detection, and lifecycle management.

This project demonstrates how traditional IAM and IGA principles can be applied to AI agent identities.

---

## 📊 Key Results

| Metric | Outcome |
|---|---:|
| AI Agent Identities Provisioned | 5 |
| Agent Blueprints Configured | 4 |
| Technical Ownership Coverage | 100% |
| Business Sponsorship Coverage | 100% |
| Inventory Count Discrepancies | 0 |
| Simulated Ownerless Identity Detected | 1 |
| Agent Suspension and Reactivation | ✅ Passed |
| Automated Inventory Export | ✅ Completed |

---

## 🛠️ Technical Skills Demonstrated

| Domain | Skills |
|---|---|
| AI IAM | AI agent provisioning, Agent ID, blueprint configuration |
| Identity Governance | Ownership, sponsorship, accountability |
| Automation | PowerShell, Microsoft Graph API, pagination, CSV reporting |
| Identity Lifecycle | Provisioning, suspension, reactivation |
| Security | Least privilege, NHI risk assessment |
| Troubleshooting | Root cause analysis, blueprint association validation |
| Compliance | Inventory reconciliation, audit evidence, executive reporting |

---

## 🏢 Business Scenario

Velvet Soul Records is introducing AI agents to support its finance department.

The CISO requires visibility into:

- Which AI agent identities exist.
- Who owns and sponsors each identity.
- Whether identities are properly governed.
- Whether unmanaged identities can be detected.
- How identities can be suspended and reactivated.

My objective was to implement and validate these identity governance controls before authorizing production access.

---

## 🏗️ Solution Architecture

```mermaid
flowchart TD

    A[Microsoft Entra Agent ID]

    A --> B[Finance Multi-instance Blueprint]
    A --> C[Invoice Single-instance Blueprint]
    A --> D[Expense Single-instance Blueprint]
    A --> E[Royalty Single-instance Blueprint]

    B --> F[Finance Agent Identity]
    B --> G[Finance Compliance Agent]

    C --> H[Invoice Agent]
    D --> I[Expense Agent]
    E --> J[Royalty Agent]
```

| Agent Identity | Business Function | Instance Mode |
|---|---|---|
| VSR Finance Agent Blueprint | Finance Operations | Multi-instance |
| VSR Finance Compliance Agent | Financial Compliance | Multi-instance |
| VSR Invoice Agent | Invoice Management | Single-instance |
| VSR Expense Agent | Expense Management | Single-instance |
| VSR Royalty Agent | Royalty Management | Single-instance |

The first Finance agent identity shares its display name with the parent blueprint.

---

## 🚀 Implementation Highlights

### 1. AI Agent Provisioning

- Established an initial identity inventory baseline.
- Configured single-instance and multi-instance blueprints.
- Provisioned five AI agent identities.
- Assigned technical owners and business sponsors.
- Validated agent-to-blueprint relationships.

**Evidence:**

<!-- Insert screenshot of Agent Identities inventory -->

---

### 2. Automated Discovery and Inventory

Connected to Microsoft Graph using read-only permissions:

- `AgentIdentity.Read.All`
- `Application.Read.All`

Developed PowerShell automation to:

- Retrieve AI agent identities.
- Enumerate ownership information.
- Identify enabled and disabled identities.
- Retrieve blueprint relationships.
- Generate a CSV inventory.
- Reconcile discovery results against the Entra portal.

| Discovery Source | Identities Found |
|---|---:|
| Microsoft Entra Admin Center | 5 |
| Microsoft Graph PowerShell | 5 |
| Count Discrepancy | 0 |

**Evidence:**

<!-- Insert screenshot of PowerShell inventory results -->

---

### 3. Ownership and Sponsorship Governance

Validated accountability across all five agent identities.

| Governance Control | Result |
|---|---|
| Assigned Technical Owners | ✅ 5/5 |
| Assigned Business Sponsors | ✅ 5/5 |
| Ownerless Live Identities | ✅ 0 |

Simulated an ownership violation by modifying a local inventory copy.

The automation successfully detected the VSR Expense Agent as an ownerless identity without modifying the live Entra configuration.

**Evidence:**

<!-- Insert screenshot of simulated ownerless identity detection -->

---

### 4. AI Agent Lifecycle Management

Validated the suspension and reactivation of the VSR Royalty Agent.

```mermaid
flowchart LR

    A[Provisioned] --> B[Enabled]
    B --> C[Disabled]
    C --> D[Security Review]
    D --> E[Reactivated]
```

| Lifecycle Test | Graph Status | Result |
|---|---|---|
| Initial Provisioning | True | ✅ Passed |
| Agent Suspension | False | ✅ Passed |
| Agent Reactivation | True | ✅ Passed |

Microsoft Graph successfully reflected the administrative identity status changes.

Actual runtime authentication and token revocation were outside the scope of this test.

**Evidence:**

<!-- Insert screenshot of disabled status -->

<!-- Insert screenshot of reactivated status -->

---

## 🔍 Troubleshooting and Root Cause Analysis

| Category | Details |
|---|---|
| Issue | Agent identities had different Blueprint Application IDs |
| Investigation | Compared agent identities, blueprints, and instance modes |
| Root Cause | The creation wizard defaulted to Start new, creating separate single-instance blueprints |
| Resolution | Selected Create from template using the existing Finance blueprint |
| Validation | Confirmed two identities linked to the multi-instance Finance blueprint |
| Outcome | Successfully demonstrated both provisioning architectures |

Rather than deleting the original identities, I retained them to demonstrate the differences between single-instance and multi-instance provisioning.

This troubleshooting exercise strengthened my understanding of AI identity architecture and configuration validation.

**Evidence:**

<!-- Insert screenshot of single-instance and multi-instance blueprints -->

---

## 🛡️ Governance Risk Assessment

| Risk | Recommended Control |
|---|---|
| Missing Owner | Automated ownership monitoring |
| Missing Sponsor | Mandatory business accountability |
| Excessive Permissions | Least privilege and access reviews |
| Incorrect Blueprint Association | Configuration validation |
| Dormant Agent | Periodic activity reviews |
| Unauthorized Reactivation | Approval workflows and audit monitoring |
| Incomplete Inventory | Automated discovery and reconciliation |

---

## ✅ Control Validation

| Control | Result |
|---|---|
| AI Agent Provisioning | ✅ Passed |
| Blueprint Relationship Validation | ✅ Passed |
| Automated Identity Discovery | ✅ Passed |
| Ownership Verification | ✅ Passed |
| Sponsorship Verification | ✅ Passed |
| CSV Inventory Generation | ✅ Passed |
| Simulated Ownerless Identity Detection | ✅ Passed |
| Agent Suspension and Reactivation | ✅ Passed |
| Comprehensive Effective Permissions Review | ⏳ Future Enhancement |
| Runtime Authentication Testing | ⏳ Future Enhancement |

---

## 📋 Repository Resources

| Resource | Description |
|---|---|
| [PowerShell Scripts](./scripts/) | Automated discovery, governance assessment, and status validation |
| [Agent Inventory](./reports/Agent-Inventory.csv) | Sanitized AI identity inventory |
| [Risk Register](./reports/Risk-Register.csv) | Governance risks and recommended controls |
| [CISO Findings Report](./reports/CISO-Findings.md) | Executive assessment summary |
| [Screenshots](./screenshots/) | Configuration and validation evidence |

---

## 💡 Business Value

This project demonstrates how an IAM team can:

- Improve visibility into enterprise AI agent identities.
- Establish technical and business accountability.
- Reduce reliance on manual identity inventory processes.
- Identify potential AI identity governance violations.
- Support security investigations through identity suspension.
- Strengthen audit readiness through repeatable reporting.

---

## 🎓 Key Takeaways

AI identity security extends beyond provisioning. Organizations must establish accountability, verify access, monitor identity activity, and govern AI agents throughout their lifecycle.

Through this project, I applied existing IAM and identity governance knowledge to emerging AI identity security challenges.

---

## 🔮 Future Enhancements

- AI agent entitlement management and access packages.
- Conditional Access for AI agents.
- Effective API permission assessments.
- Automated dormant identity detection.
- OAuth authentication and token validation.
- Expanded Non-Human Identity governance.

---

## 👩🏽‍💻 Author

**Keneisha Newman**

Okta Certified Administrator | CompTIA Security+ | Microsoft Entra ID | Identity & Access Management | Identity Governance | AI IAM

[View My GitHub Portfolio](https://github.com/knew416)

---

**Project Type:** Independent hands-on technical lab

**Learning Inspiration:** The IAM Lab — Discover and Inventory AI Agents at Northbridge Finance.

This project uses a fictional organization and lab identities. The ownership violation was simulated, while provisioning, discovery, ownership verification, and lifecycle status changes were performed in Microsoft Entra.


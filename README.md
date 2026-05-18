# StellarPayroll Africa

> Open-source payroll disbursement for African SMEs — built on the Stellar network.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Wave Program](https://img.shields.io/badge/Stellar-Wave%20Program-blueviolet)](https://drips.network/wave/stellar)
[![Status: MVP](https://img.shields.io/badge/Status-MVP%20Development-orange)]()

---

## What is StellarPayroll Africa?

StellarPayroll Africa is an open-source payroll platform that lets African SMEs pay employees in local currencies (NGN, GHS, KES) or USDC — directly into mobile money wallets (M-Pesa, MTN MoMo, Airtel Money) or bank accounts — with near-zero fees and near-instant settlement.

It is built on top of the [Stellar Disbursement Platform (SDP)](https://github.com/stellar/stellar-disbursement-platform-backend) and extended with payroll-specific logic: tax deduction engines, payslip generation, multi-sig approval workflows, and on-chain audit trails via Soroban smart contracts.

**Target markets:** Nigeria 🇳🇬 · Ghana 🇬🇭 · Kenya 🇰🇪

---

## Why StellarPayroll Africa?

| Problem | Traditional tools | StellarPayroll Africa |
|---|---|---|
| Transaction fees | 1.5–3.5% (Paystack, Flutterwave) | < $0.001 per payment |
| Settlement speed | 1–5 business days | 3–5 seconds |
| Unbanked workers | Requires bank account | Works with mobile money + USSD |
| Open source | None available | Fully open source |
| Tax compliance | Manual / proprietary | Built-in NG / GH / KE engines |
| Audit trail | Internal only | On-chain via Soroban |

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                   StellarPayroll Africa                   │
│                                                           │
│  ┌─────────────┐   ┌──────────────┐   ┌───────────────┐ │
│  │  Employer   │   │   Payroll    │   │   Employee    │ │
│  │  Dashboard  │   │   Engine     │   │   Portal      │ │
│  │  (Next.js)  │   │  (Go API)    │   │  (PWA/SMS)    │ │
│  └──────┬──────┘   └──────┬───────┘   └───────┬───────┘ │
│         │                 │                    │         │
│  ┌──────▼─────────────────▼────────────────────▼──────┐ │
│  │           StellarPayroll Core API (Go)              │ │
│  │  • Payroll scheduling     • Tax/deduction engine    │ │
│  │  • Employee registry      • Payslip generation      │ │
│  │  • Approval workflows     • Audit logs              │ │
│  └──────────────────────┬──────────────────────────────┘ │
│                         │                                 │
│  ┌──────────────────────▼──────────────────────────────┐ │
│  │        Stellar Disbursement Platform (SDP)           │ │
│  │   (forked + extended with payroll-specific logic)    │ │
│  └──────────────────────┬──────────────────────────────┘ │
└─────────────────────────┼───────────────────────────────┘
                          │
          ┌───────────────┼───────────────┐
          ▼               ▼               ▼
    ┌──────────┐   ┌──────────┐   ┌──────────────┐
    │ Paychant │   │Yellowcard│   │    Cowrie     │
    │ NG/GH/KE │   │ 20 AF    │   │   Nigeria     │
    └────┬─────┘   └────┬─────┘   └──────┬───────┘
         │              │                │
    ┌────▼──────────────▼────────────────▼───────┐
    │  M-Pesa · MTN MoMo · Airtel Money          │
    │  GTBank · Zenith · Access · Equity Bank     │
    └────────────────────────────────────────────┘
```

### Stellar Network Layer

| Component | Technology | Purpose |
|---|---|---|
| Settlement asset | USDC on Stellar | Stable, instant, near-zero fees |
| Smart contracts | Soroban (Rust) | Vesting schedules, multi-sig payroll approval |
| Auth | SEP-10 | Wallet authentication |
| On/off-ramp | SEP-24 | Anchor interactive flow |
| KYC | SEP-12 | KYC data passing to anchors |

---

## Repository Structure

```
stellarpayroll-africa/
├── apps/
│   ├── dashboard/          # Next.js 14 employer UI (this repo)
│   ├── api/                # Go core API
│   └── employee-portal/    # PWA for employees (no-smartphone path)
├── contracts/
│   ├── payroll-vault/      # Soroban: time-locked multi-sig vault
│   └── payroll-registry/   # Soroban: on-chain payroll audit hashes
├── packages/
│   ├── tax-engine/         # Country tax calculation library (NG/GH/KE)
│   ├── payslip-generator/  # PDF payslip package (Puppeteer)
│   └── anchor-client/      # Typed SEP-24 client
├── sdp-extensions/         # SDP fork patches
├── docs/                   # Architecture, API, contributor guides
├── docker-compose.yml      # Full local dev stack
└── .github/
    ├── ISSUE_TEMPLATE/
    └── workflows/
```

> **This repo** (`payroll-africa-frontend`) is the `apps/dashboard` component — the Next.js employer dashboard.

---

## Features

### Employer Dashboard
- Organization setup and multi-tenant management
- Employee registry with CSV bulk upload
- Pay period creation and scheduling
- Gross-to-net payroll calculation with live deduction preview
- Multi-sig approval workflow (e.g. CEO + Finance must both approve)
- Real-time disbursement status tracking
- Payslip PDF download and email/SMS delivery

### Tax & Compliance Engine
Built-in deduction calculations for three countries:

**Nigeria** — PAYE (7–24%), Pension (8% employee / 10% employer), NHIS (1.75%), NHF (2.5%)

**Ghana** — PAYE (0–30%), SSNIT (5.5% employee / 13% employer), NHIL (2.5%)

**Kenya** — PAYE (KRA bands), NSSF (KES 200/mo), NHIF (KES 500–1,700/mo), Housing Levy (1.5%)

### Employee Onboarding (No smartphone required)
```
Employer uploads CSV
        ↓
SMS sent to employee:
"Your employer has sent your salary. Download the wallet app
 or reply USSD to receive on M-Pesa. Code: 4829"
        ↓
Employee chooses:
  A) Wallet app  → SEP-24 flow → receives USDC
  B) USSD code   → no-data flow → off-ramps to mobile money
  C) Own wallet  → enters Stellar address → direct deposit
```

### Soroban Smart Contracts
- **PayrollVault** — employer deposits USDC into a time-locked vault; funds release only after multi-sig approval
- **PayrollRegistry** — on-chain merkle root of each payroll run for tamper-proof audit (no PII stored on-chain)

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | Next.js 14 + Tailwind CSS |
| Core API | Go (extends SDP codebase) |
| Smart contracts | Rust (Soroban) |
| Database | PostgreSQL + Redis |
| Payments layer | Stellar SDP (forked) |
| Anchor protocol | SEP-10 + SEP-24 |
| PDF generation | Puppeteer (Node.js sidecar) |
| Deployment | Docker + Kubernetes (Helm) |
| Monitoring | OpenTelemetry + Grafana |

---

## Getting Started

### Prerequisites

- Node.js 20+
- Docker + Docker Compose
- A Stellar testnet account ([create one](https://laboratory.stellar.org/#account-creator))

### Local Development

```bash
# Clone the repo
git clone https://github.com/your-org/payroll-africa-frontend
cd payroll-africa-frontend

# Install dependencies
npm install

# Copy environment variables
cp .env.example .env.local

# Start the full local stack (API + DB + SDP)
docker compose up -d

# Run the dashboard
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

### Environment Variables

See [`.env.example`](.env.example) for all required variables. Key ones:

| Variable | Description |
|---|---|
| `NEXT_PUBLIC_API_URL` | Core API base URL |
| `NEXT_PUBLIC_STELLAR_NETWORK` | `testnet` or `mainnet` |
| `NEXT_PUBLIC_HORIZON_URL` | Stellar Horizon endpoint |
| `PAYCHANT_API_KEY` | Paychant anchor credentials |
| `YELLOWCARD_API_KEY` | Yellowcard anchor credentials |

---

## API Reference

Full OpenAPI spec lives in [`docs/api/openapi.yaml`](docs/api/openapi.yaml). Core endpoints:

```
POST /api/v1/organizations          Create organization
POST /api/v1/employees              Add employee
POST /api/v1/employees/bulk         CSV bulk upload
POST /api/v1/payroll                Create payroll run
POST /api/v1/payroll/:id/approve    Approve payroll run
POST /api/v1/payroll/:id/execute    Trigger disbursement
GET  /api/v1/payroll/:id/status     Track payment status
GET  /api/v1/payroll/:id/payslips   Download payslip PDFs
```

### Webhook Events

```
payroll.created       payroll.approved      payroll.disbursing
payroll.completed     payment.failed        employee.onboarded
```

---

## Anchor Integrations

| Anchor | Countries | Rails | SEP |
|---|---|---|---|
| Paychant | NG, GH, KE, UG | Mobile money, bank transfer | SEP-24 |
| Yellowcard | 20 African countries | Mobile money, cash | SEP-24 |
| Cowrie | Nigeria | GTBank, Zenith, bank transfer | SEP-6, SEP-24 |
| MoneyGram | Global fallback | 475k+ cash locations | SEP-6 |

---

## MVP Roadmap

### Phase 1 — Foundation (Weeks 1–6)
- [ ] Fork SDP backend; multi-tenant PostgreSQL schema
- [ ] Employer dashboard: org setup, CSV upload, pay period creation
- [ ] Nigerian PAYE + Pension + NHIS payroll engine
- [ ] Paychant SEP-24 integration; SMS employee onboarding
- [ ] `PayrollVault` Soroban contract on testnet

**Milestone:** Single org runs payroll for 10 Nigerian employees on testnet end-to-end.

### Phase 2 — Expand & Harden (Weeks 7–12)
- [ ] Ghana + Kenya tax engines
- [ ] Yellowcard anchor integration
- [ ] Payslip PDF generation (email + SMS delivery)
- [ ] Multi-sig approval workflow
- [ ] `PayrollRegistry` on-chain audit contract
- [ ] Security audit + staging environment

**Milestone:** Three countries live on mainnet. First real SME pilot.

### Phase 3 — Wave Submission (Weeks 13–16)
- [ ] OpenAPI docs + contributor guide
- [ ] GitHub issues tagged for Wave contributors
- [ ] Docker Compose local dev sandbox with seeded data
- [ ] Landing page + demo video
- [ ] Apply to Stellar Wave program

---

## Contributing

We welcome contributions! This project is part of the **Stellar Wave Program** — contributors earn **4x points** on tagged issues.

### Issue Labels

| Label | Description |
|---|---|
| `good-first-issue` | Frontend UI components, tax rate updates |
| `anchor-integration` | Adding new anchor support |
| `country-support` | New tax jurisdiction |
| `smart-contract` | Soroban development |
| `4x-points` | High-value Wave issues |

See [CONTRIBUTING.md](CONTRIBUTING.md) to get started.

---

## License

[MIT](LICENSE) — free to use, fork, and build on.

---

## Links

- [Stellar Disbursement Platform](https://github.com/stellar/stellar-disbursement-platform-backend)
- [Soroban Smart Contracts](https://soroban.stellar.org)
- [Stellar Wave Program](https://drips.network/wave/stellar)
- [Drips Network Maintainer Onboarding](https://www.drips.network/wave/maintainer-onboarding/install-app)

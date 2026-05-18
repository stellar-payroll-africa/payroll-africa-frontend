# Architecture

## Overview

StellarPayroll Africa is a monorepo. This repo (`payroll-africa-frontend`) contains the Next.js employer dashboard (`apps/dashboard`).

## Component Map

| Component | Repo | Description |
|---|---|---|
| Employer Dashboard | this repo | Next.js 14 UI for org admins |
| Core API | `apps/api` | Go service; payroll engine, tax calculations, SDP bridge |
| Employee Portal | `apps/employee-portal` | PWA + USSD path for workers |
| PayrollVault | `contracts/payroll-vault` | Soroban multi-sig vault |
| PayrollRegistry | `contracts/payroll-registry` | On-chain audit hash registry |
| Tax Engine | `packages/tax-engine` | NG/GH/KE deduction library |
| Anchor Client | `packages/anchor-client` | Typed SEP-24 wrapper |

## Data Flow — Payroll Run

```
1. Employer creates pay period + uploads employee CSV
2. Tax engine calculates gross → net for each employee
3. Employer (+ co-signer) approves via multi-sig
4. PayrollVault contract locks USDC on Stellar
5. SDP executes bulk disbursement via anchor (Paychant / Yellowcard)
6. Employees receive SMS + funds in mobile money wallet
7. PayrollRegistry records merkle root of run on-chain
8. Payslip PDFs generated and delivered
```

## Stellar Standards Used

- **SEP-10** — wallet authentication
- **SEP-12** — KYC data to anchors
- **SEP-24** — interactive on/off-ramp flow

## Anchor Selection Logic

```
Nigeria  → Paychant (primary) → Yellowcard (fallback) → MoneyGram (cash)
Ghana    → Paychant (primary) → Yellowcard (fallback)
Kenya    → Paychant (primary) → Yellowcard (fallback)
Other    → Yellowcard → MoneyGram
```

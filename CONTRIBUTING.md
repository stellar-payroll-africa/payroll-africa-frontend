# Contributing to StellarPayroll Africa

Thank you for your interest in contributing! This project is part of the **Stellar Wave Program** — contributors earn **4x points** on tagged issues.

## Ways to Contribute

- Fix bugs or implement features from [open issues](../../issues)
- Add or improve tax rate calculations for NG/GH/KE
- Build new anchor integrations
- Improve documentation
- Write tests

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/payroll-africa-frontend`
3. Install dependencies: `npm install`
4. Copy env vars: `cp .env.example .env.local`
5. Start the dev stack: `docker compose up -d`
6. Run the dashboard: `npm run dev`

## Issue Labels

| Label | Description | Wave Points |
|---|---|---|
| `good-first-issue` | Frontend UI components, tax rate updates | Standard |
| `anchor-integration` | Adding new anchor support | 4x |
| `country-support` | New tax jurisdiction | 4x |
| `smart-contract` | Soroban development | 4x |
| `4x-points` | High-value Wave issues | 4x |

## Pull Request Guidelines

- Keep PRs focused — one feature or fix per PR
- Add tests for new logic (especially tax calculations)
- Run `npm run lint` and `npm run test` before submitting
- Reference the issue number in your PR description: `Closes #123`

## Code Style

- TypeScript strict mode is enabled
- ESLint + Prettier are configured — run `npm run lint:fix` to auto-format
- Follow existing patterns in the codebase

## Questions?

Open a [GitHub Discussion](../../discussions) or join the conversation in the issue thread.

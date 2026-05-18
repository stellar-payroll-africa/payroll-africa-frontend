-- StellarPayroll Africa — PostgreSQL schema

CREATE TABLE organizations (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name          TEXT NOT NULL,
  country       CHAR(2) NOT NULL CHECK (country IN ('NG','GH','KE')),
  tax_id        TEXT,
  stellar_account TEXT,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  org_id        UUID NOT NULL REFERENCES organizations(id),
  name          TEXT NOT NULL,
  phone         TEXT NOT NULL,
  email         TEXT,
  national_id   TEXT,
  wallet_address TEXT,
  status        TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','onboarded','active')),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE pay_periods (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  org_id        UUID NOT NULL REFERENCES organizations(id),
  start_date    DATE NOT NULL,
  end_date      DATE NOT NULL,
  pay_date      DATE NOT NULL,
  status        TEXT NOT NULL DEFAULT 'draft'
    CHECK (status IN ('draft','pending_approval','approved','disbursing','completed','failed')),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE payroll_items (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  pay_period_id UUID NOT NULL REFERENCES pay_periods(id),
  employee_id   UUID NOT NULL REFERENCES employees(id),
  gross_amount  NUMERIC(18,7) NOT NULL,
  net_amount    NUMERIC(18,7) NOT NULL,
  currency      TEXT NOT NULL DEFAULT 'USDC',
  status        TEXT NOT NULL DEFAULT 'pending'
);

CREATE TABLE deductions (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  payroll_item_id UUID NOT NULL REFERENCES payroll_items(id),
  type            TEXT NOT NULL CHECK (type IN ('PAYE','NHIS','PENSION','SSNIT','NHIL','NSSF','NHIF','HOUSING_LEVY','NHF','CUSTOM')),
  amount          NUMERIC(18,7) NOT NULL,
  description     TEXT
);

CREATE TABLE disbursements (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  payroll_item_id UUID NOT NULL REFERENCES payroll_items(id),
  sdp_payment_id  TEXT,
  stellar_tx_hash TEXT,
  anchor          TEXT,
  status          TEXT NOT NULL DEFAULT 'pending',
  settled_at      TIMESTAMPTZ
);

CREATE TABLE payslips (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  payroll_item_id UUID NOT NULL REFERENCES payroll_items(id),
  pdf_url         TEXT,
  sent_at         TIMESTAMPTZ
);

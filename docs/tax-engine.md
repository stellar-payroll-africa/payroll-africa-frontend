# Tax Engine

Documents the gross-to-net calculation logic for each supported country.

## Nigeria

| Deduction | Rate | Notes |
|---|---|---|
| PAYE | 7–24% progressive | On taxable income after reliefs |
| Pension (employee) | 8% of gross | Mandatory |
| Pension (employer) | 10% of gross | Recorded, not deducted from net |
| NHIS | 1.75% | National Health Insurance Scheme |
| NHF | 2.5% | National Housing Fund |

### PAYE Bands (Nigeria)
| Annual Taxable Income (NGN) | Rate |
|---|---|
| First 300,000 | 7% |
| Next 300,000 | 11% |
| Next 500,000 | 15% |
| Next 500,000 | 19% |
| Next 1,600,000 | 21% |
| Above 3,200,000 | 24% |

## Ghana

| Deduction | Rate | Notes |
|---|---|---|
| PAYE | 0–30% progressive | Per GRA bands |
| SSNIT (employee) | 5.5% | Social Security |
| SSNIT (employer) | 13% | Recorded only |
| NHIL | 2.5% | National Health Insurance Levy |

## Kenya

| Deduction | Rate | Notes |
|---|---|---|
| PAYE | Progressive | Per KRA bands |
| NSSF | KES 200/month | Fixed |
| NHIF | KES 500–1,700/month | Graduated by gross |
| Housing Levy | 1.5% | Affordable Housing Levy |

## Calculation Order

```
gross_amount
  - pension_employee       (NG: 8%, GH: 5.5%)
  - nhis / nhil            (NG: 1.75%, GH: 2.5%)
  - nhf                    (NG: 2.5%)
  - nssf / nhif            (KE: fixed)
  - housing_levy           (KE: 1.5%)
= taxable_income
  - paye                   (progressive bands)
= net_amount
```

# Data dictionary

The dataset uses integer-coded fields. Interpret codes with the accompanying `data/raw/codetable.txt`; do not treat every integer-coded field as a continuous measurement.

| Processed field | Original field | Meaning / coding notes |
|---|---|---|
| `status` | `laufkont` | Checking-account status: 1 no checking account; 2 below 0 DM; 3 from 0 to below 200 DM; 4 at least 200 DM / salary for at least one year. |
| `duration` | `laufzeit` | Credit duration (months). |
| `credit_history` | `moral` | 0 past repayment delay; 1 critical account / other credits elsewhere; 2 no credits or all credits paid duly; 3 existing credits paid duly so far; 4 all credits at this bank paid duly. |
| `purpose` | `verw` | Credit purpose: 0 others; 1 new car; 2 used car; 3 furniture/equipment; 4 radio/TV; 5 domestic appliances; 6 repairs; 7 education; 8 vacation; 9 retraining; 10 business. |
| `amount` | `hoehe` | Credit amount, denominated in historical Deutsche Mark (DM). |
| `savings` | `sparkont` | 1 unknown/no account; 2 below 100 DM; 3 100–below 500 DM; 4 500–below 1,000 DM; 5 at least 1,000 DM. |
| `employment_duration` | `beszeit` | 1 unemployed; 2 below 1 year; 3 1–below 4 years; 4 4–below 7 years; 5 at least 7 years. |
| `installment_rate` | `rate` | Installment rate as a percentage of disposable income, coded 1 at least 35; 2 25–below 35; 3 20–below 25; 4 below 20. |
| `personal_status_sex` | `famges` | Coded personal-status/sex categories; see the original codebook for exact labels. |
| `other_debtors` | `buerge` | 1 none; 2 co-applicant; 3 guarantor. |
| `present_residence` | `wohnzeit` | 1 below 1 year; 2 1–below 4 years; 3 4–below 7 years; 4 at least 7 years. |
| `property` | `verm` | 1 unknown/no property; 2 car or other; 3 building-society savings agreement/life insurance; 4 real estate. |
| `age` | `alter` | Age in years. |
| `other_installment_plans` | `weitkred` | 1 bank; 2 stores; 3 none. |
| `housing` | `wohn` | 1 for free; 2 rent; 3 own. |
| `number_credits` | `bishkred` | 1 one; 2 two to three; 3 four to five; 4 six or more. |
| `job` | `beruf` | 1 unemployed/unskilled non-resident; 2 unskilled resident; 3 skilled employee/official; 4 manager/self-employed/highly qualified employee. |
| `people_liable` | `pers` | 1 three or more; 2 zero to two. |
| `telephone` | `telef` | 1 no; 2 yes, under customer name. |
| `foreign_worker` | `gastarb` | 1 yes; 2 no. |
| `credit_risk` | `kredit` | Target: 0 bad/unfavorable; 1 good/favorable. |

## Interpretation cautions

- DM means Deutsche Mark, the historical currency unit used in the dataset. Do not treat these amounts as current purchasing power or as current euros.
- Some category descriptions combine multiple concepts (for example, `personal_status_sex`). Preserve the original codebook's terminology when interpreting them.
- The complete supplied codebook is included in `data/raw/codetable.txt`.

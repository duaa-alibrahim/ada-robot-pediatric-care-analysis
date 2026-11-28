# Closing the Pediatric Rehabilitation Gap in Syria: A Cost-Effectiveness and Capacity Scenario Analysis of Adopting "Ada" Support Robots (2026–2031)

## 1. Executive Summary & Answer First
**Yes — benchmarking global assistive robotics demonstrates that adopting a segmented "Ada" robotics model (Physical Robot + Digital Twin) at a target subscription price of $100/month ($5.00 per 30-minute session) can reduce per-session therapy costs in Syria by 72.2% (vs. $18.00 traditional baseline) and expand center supervision capacity up to 4x–5x.**

Directly answering the research questions posed in our project proposal:
1. **Care Gap & Workforce Shortage:** Across 20 MENA+Turkey countries, multiple linear regression ($R^2 = 0.982, p < 0.001, n = 20$) shows that severe child psychiatrist shortages and high out-of-pocket health spending are **strongly associated** with wider pediatric care gaps. In Syria (`0.03` child psychiatrists per 100k; `94.5%` macro pediatric mental health gap), field estimates indicate that **91.7%** of children and youth with Autism and Down Syndrome (`275,100` of `300,000` cases)—and **`545,100` total cases** including Developmental Speech Disorders—lack structured care across the country's 160 specialized centers.
2. **Projected Cost Reduction & B2B/NGO Target Market (`1% SOM`):** Global assistive robots (`QTrobot`, `NAO V6`, `Milo`, `KASPAR`) cut therapy costs by **55.8%** and show a directional engagement gain of **+18.29 percentage points** (one-sided $p = 0.0417$, $n = 7$) while shifting specialist supervision ratios from `1:1` toward `1:4–1:5`. Projecting a localized **$3,000–$5,000 Physical Ada Robot** (for Autism, preventing screen exposure) and a **$100/month Ada Digital Twin target plan** (20 × 30-min sessions/month for Down Syndrome and Speech Disorders) yields a theoretical Serviceable Available Market (`SAM`) of **$654.12M/year**. Accounting for local household purchasing power constraints, targeting a realistic **1% Serviceable Obtainable Market (`SOM`) over 5 years** via **rehabilitation centers and humanitarian NGOs (`B2B/B2G`)** serves **`5,451` children and youth annually** (`$6.54M/year`).

---

## 2. Alignment with Project Proposal: Problem Statement & Objectives

### Problem Statement
> *"What is the estimated size of the psychological and rehabilitation care gap for children with Autism and Down Syndrome in Syria, and what is the projected financial and operational impact of adopting 'Ada' mental health support robots on per-session cost reduction and center patient capacity compared to traditional one-on-one therapy?"*
*(Scope Note: Following initial epidemiological profiling, Developmental Speech Disorders and the underserved youth cohort aged 10–20 were integrated alongside Autism and Down Syndrome to reflect complete rehabilitation center demand.)*

### Research Objectives & Findings Mapping

| Proposal Objective | Analytical Method | Quantitative Finding & Modeling Projection |
| :--- | :--- | :--- |
| **1. To quantify** the pediatric care gap and specialist shortage in Syria and MENA | Cross-national profiling & Syrian demographic decomposition | Syria faces a **`94.5%` macro care gap** (`0.03` child psychiatrists/100k) and an estimated **`91.7%` condition-specific gap** (`275,100` unserved Autism/Down cases; `545,100` including Speech Disorders). |
| **2. To model** care gap drivers, operating costs, and 5-year adoption scenarios | Multiple Linear Regression (`OLS`) & `TAM/SAM/SOM` tiering | Regional gap model yields **$R^2 = 0.982$** ($n=20$); capturing **1% of Syria's `$654.12M` theoretical SAM (`$6.54M/yr` SOM)** over 5 years via B2B/NGO buyers serves **`5,451` patients/year**. |
| **3. To evaluate** projected cost reduction and capacity gains vs. traditional therapy | `SQL LEFT JOIN` unit economics & `Welch's t-test` | At a **$100/mo target price (`$5.00/session`)**, session cost drops **72.2%** vs. local care (`$18.00`); global robots show **+18.29 percentage points** engagement gain and `1:4–1:5` supervision ratios. |
| **4. To deliver** an evidence-based adoption roadmap, SWOT, and risk safeguards | `SWOT` matrix, clinical/privacy guardrails & B2B/NGO plan | Phased rollout across Syria's **160 rehab centers** and **1,200–1,500 private schools** supported by NGO sponsorship and child data-privacy protocols. |

---

## 3. Data Sources & Preparation

### Datasets (`data/`)
1. **`data/global_assistive_robots_benchmarks.csv` (7 records, 10 fields):** Verified 2026 institutional pricing and clinical performance benchmarks comparing 3 traditional therapy models (`CDC`, `Autism Speaks`, `WHO EMRO Syria`) with 4 established assistive robots (`LuxAI QTrobot RD-V3`, `Aldebaran NAO V6`, `RoboKind Milo`, and `University of Hertfordshire KASPAR`).
2. **`data/mena_mental_health_care_gap.csv` (20 records, 9 fields):** Cross-national indicators for Syria and 19 regional MENA+T countries covering general psychiatrists per 100k, child psychiatrists per 100k, out-of-pocket health expenditure (%), autism prevalence (%), and uncovered care gap (%) sourced from **WHO Mental Health Atlas** and **World Bank Open Data**.
3. **`data/syria_pediatric_care_official_2026.csv` (3 core conditions, 21 fields):** Syria 2026 demographic and epidemiological projection combining **Syrian Central Bureau of Statistics** population structure (25.4M total; 61.5% children 0–14 vs. 38.5% youth 10–20 within the 0–20 cohort), **Ministry of Social Affairs and Labor (MoSAL Oct 2026)** disability registry benchmark (`326,620` registered individuals), **UNICEF / sector field estimates** (160 centers; 8.3%–10.0% estimated coverage), and the **Ada Robot target pricing scenario** (`$100/month` for 20 × 30-min sessions = `$5.00/session`; `$3,000` family / `$5,000` center physical robot).

### Data Cleaning & Standardization Log
* **Currency Standardization:** Converted all hardware and session costs to `USD` (e.g., converting `KASPAR` prototype cost from `£1,300` to `$2,118`).
* **Unit Harmonization:** Standardized workforce metrics to **per 100,000 population** and therapy intensity to **weekly hours** and **30-minute sessions**.
* **Validation Checks:** Confirmed zero missing values (`0 NULLs`), zero duplicate country/condition keys, and consistent income-group taxonomies (`Low_Income`, `Lower_Middle`, `Upper_Middle`, `High_Income`).

---

## 4. Analytical Results & Visual Storytelling

### A. Descriptive & Diagnostic SQL Summary (`code/01_sql_analysis.sql`)
Using **PostgreSQL**, we computed group means, sample standard deviations (`STDDEV_SAMP`), medians (`PERCENTILE_CONT(0.5)`), and executed a `LEFT JOIN` linking Syria's care projection to local traditional benchmarks:

| Analysis Stage | Segment | Count | Avg Session Cost / Metric | Key Impact Metric | Executive Takeaway |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Global Benchmarks** | Assistive Robots | 4 Systems | `$23.25` (Median `$24.50`) | `+38.6%` Engagement | **55.8% lower session cost** & **+18.29 pp higher engagement** vs. global traditional care |
| **1. Global Benchmarks** | Traditional Therapy | 3 Models | `$52.67` (Median `$65.00`) | `+20.3%` Engagement | High cost dispersion (`SD = $30.44`) driven by US vs. local pricing |
| **2. Regional Gap (MENA+T)** | Low-Income (incl. Syria) | 3 Countries | `0.02` Child Psych / 100k | `96.3%` Uncovered Gap | Syria has `0.03` child psychiatrists/100k and a **`94.5%` macro care gap** |
| **2. Regional Gap (MENA+T)** | High-Income (GCC) | 6 Countries | `0.54` Child Psych / 100k | `48.8%` Uncovered Gap | Even wealthy regional markets face ~49% unserved demand |
| **3. Syria 2026 Projection** | Autism (`Physical Robot`) | 183,400 Gap | `$5.00` target (vs. `$18.00`) | **72.2% Target Savings** | `$3,000` family / `$5,000` center robot; **`$2.20M/yr` 1% SOM** (`$220.08M` theoretical SAM) |
| **3. Syria 2026 Projection** | Down Syndrome (`Digital Twin`) | 91,700 Gap | `$5.00` target (vs. `$18.00`) | **72.2% Target Savings** | Zero hardware barrier (`$0`); **`$1.10M/yr` 1% SOM** (`$110.04M` theoretical SAM) |
| **3. Syria 2026 Projection** | Speech Disorders (`Digital Twin`) | 270,000 Gap | `$5.00` target (vs. `$18.00`) | **72.2% Target Savings** | Zero hardware barrier (`$0`); **`$3.24M/yr` 1% SOM** (`$324.00M` theoretical SAM) |

---

### B. Visualizations (`visualizations/`)

1. **Global Cost Efficiency:** Imported Western robots (`$12–$32/session`) cut global therapy costs by 55.8%, yet remain expensive for Syria's `$18/session` baseline—validating the need for a localized target model like Ada (`$5/session`).
   ![Global Robots vs Traditional](visualizations/chart1_robots_vs_traditional.png)

2. **Workforce Shortage vs. Care Gap:** Across 20 MENA+T countries, severe child psychiatrist shortages strongly correlate with >90% macro care gaps, placing Syria (`0.03/100k`, `94.5%` gap) in critical need.
   ![MENA Care Gap Scatter](visualizations/chart2_mena_care_gap.png)

3. **Syria Demographic Care Gap:** Out of `600,000` estimated cases across Autism (`200k`), Down Syndrome (`100k`), and Speech Disorders (`300k`), **`545,100` children (61.5%) and youth (38.5%)** currently receive no structured care.
   ![Syria Demographics Gap](visualizations/chart3_syria_demographics_gap.png)

4. **Target Unit Economics & Market Tiering (`TAM / SAM / 1% SOM`):** Delivering 20 × 30-minute sessions at a target subscription of `$100/month` (`$5/session`) projects a `72.2%` per-session cost reduction across a **`$654.12M` theoretical SAM**, translating to a realistic **`$6.54M/year` (`5,451` patients) 5-year `SOM` at 1% penetration** via B2B centers and NGOs.
   ![Syria Cost Savings and SAM](visualizations/chart4_syria_cost_savings_2033.png)

---

### C. Multiple Linear Regression (`OLS`) & Residual Diagnostics
$$\text{Uncovered Care Gap (\%)} = 81.46 - 63.34 \times (\text{Child Psychiatrists per 100k}) + 0.223 \times (\text{OOP Health Expenditure \%})$$


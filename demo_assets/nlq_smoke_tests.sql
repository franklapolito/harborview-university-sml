-- nlq_smoke_tests.sql: harborview_university (Snowflake SQL)
-- One banner per hero question in the SML repo's context/nlqs.md (NLQ 1 to NLQ 10), numbered as
-- there. Each query is the SQL a semantic layer should generate for the question, written against
-- the RAW tables, not the AtScale model, and following the model's own metric definitions:
-- census headcount and FTE are per-term snapshots (one term per answer, never summed across terms),
-- and every rate is a ratio of sums.
--
-- Names: LITERAL fully-qualified names, HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.<table>, as provided
-- by the SE. Paste into a Snowflake worksheet and run; no substitution needed.
--
-- EXECUTED 2026-11-28 against Snowflake (read-only, one statement at a time): 13 of 13 statements returned rows,
-- and every checkable result matches its Expect: line. Every Expect: line carries the answer the AtScale
-- model returned on demo2 (atscale_catalogs.harborview_university_catalog.harborview_university)
-- on 2026-11-26. nlqs.md states the same numbers were certified in SQL and over demo2 on 2026-11-09.
--
-- Time: data is as of 2026-10-31. "This fall" / "now" = the Fall 2026 census (census day
-- 2026-09-15). "Fall over fall" = Fall 2026 vs Fall 2025. FY2026 = 2025-07-01 to 2026-06-30.
-- Terms and fiscal years are resolved through DIM_DATE (TERM_NAME 'Fall 2026', FISCAL_YEAR_NAME
-- 'FY2026'), joined on each fact's DATE_KEY: the census day for enrollment, the cohort's fall
-- census day for retention, the month end for grant activity.

-- ============================================================
-- NLQ 1: "How many students are enrolled this fall, and how many FTE?"
-- Metrics: Census Headcount = SUM(HEADCOUNT), Census FTE = SUM(FTE) within ONE term (snapshots);
--          Credit Hours = SUM(CREDIT_HOURS), Tuition Revenue = SUM(TUITION_REVENUE).
-- "This fall" = Fall 2026 census.
-- Expect: AtScale demo2 model, 2026-11-26: 38,776 students (Undergraduate 32,602; Graduate 6,174),
--         35,379.8 FTE (30,787.5 / 4,592.3), 516,929.5 credit hours, $392,884,569.15 tuition.
-- ============================================================
SELECT
  c.STUDENT_LEVEL,
  SUM(f.HEADCOUNT)       AS census_headcount,
  SUM(f.FTE)             AS census_fte,
  SUM(f.CREDIT_HOURS)    AS credit_hours,
  SUM(f.TUITION_REVENUE) AS tuition_revenue
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CLASSIFICATION c
  ON c.CLASSIFICATION_KEY = f.CLASSIFICATION_KEY
WHERE d.TERM_NAME = 'Fall 2026'
GROUP BY ROLLUP (c.STUDENT_LEVEL)
ORDER BY c.STUDENT_LEVEL NULLS LAST;

-- ============================================================
-- NLQ 2: "How many students did we have in 2026?"
-- Definition: the year's headcount is its FALL census (the census of record): Fall 2026.
-- The snapshot trap: summing the Spring, Summer and Fall 2026 censuses double counts students.
-- Expect: AtScale demo2 model, 2026-11-26: governed answer 38,776 (Fall 2026; Academic Year
--         AY2026-27 also returns 38,776). Per term: Spring 2026 35,532, Summer 2026 11,379,
--         Fall 2026 38,776; the wrong sum is 85,687. By calendar Year 2026 the model returns the
--         Spring census, 35,532 (first term of the calendar year), as nlqs.md documents.
-- ============================================================
-- Governed: the fall census.
SELECT SUM(f.HEADCOUNT) AS census_headcount_fall_2026
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
WHERE d.TERM_NAME = 'Fall 2026';

-- Per-term censuses in calendar 2026 and the WRONG summed answer (contrast only).
SELECT
  d.TERM_NAME,
  SUM(f.HEADCOUNT)                         AS census_headcount,
  SUM(SUM(f.HEADCOUNT)) OVER ()            AS wrong_sum_of_censuses
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
WHERE d.YEAR_NAME = '2026'
GROUP BY d.TERM_NAME, d.TERM_KEY
ORDER BY d.TERM_KEY;

-- ============================================================
-- NLQ 3: "What is our fall-to-fall retention rate for the Fall 2025 cohort?"
-- Metric: Fall-to-Fall Retention Rate = SUM(RETAINED_SECOND_FALL) / SUM(FTFT_COHORT_SIZE)
--         (ratio of sums; the FTFT cohort is the only valid denominator).
-- Cohort: Fall 2025 (FACT_RETENTION_COHORT.DATE_KEY = the cohort's fall census day).
-- Expect: AtScale demo2 model, 2026-11-26: 86.7% (6,902 of 7,960; 0.867085). By college from
--         College of Engineering 89.3% to College of Education 81.5%. Wrong denominator: 6,902 /
--         9,699 all new first-years = 71.2%.
-- ============================================================
SELECT
  r.COLLEGE_NAME,
  SUM(r.FTFT_COHORT_SIZE)                                             AS ftft_cohort,
  SUM(r.RETAINED_SECOND_FALL)                                         AS retained_second_fall,
  SUM(r.RETAINED_SECOND_FALL) / NULLIF(SUM(r.FTFT_COHORT_SIZE), 0)    AS fall_to_fall_retention_rate,
  SUM(r.ALL_NEW_FIRST_YEARS)                                          AS all_new_first_years,
  SUM(r.RETAINED_SECOND_FALL) / NULLIF(SUM(r.ALL_NEW_FIRST_YEARS), 0) AS wrong_rate_on_all_new
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT r
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = r.DATE_KEY
WHERE d.TERM_NAME = 'Fall 2025'
GROUP BY ROLLUP (r.COLLEGE_NAME)
ORDER BY r.COLLEGE_NAME NULLS LAST;

-- ============================================================
-- NLQ 4: "How much of award HSU-1042's Year 2 budget has been spent?"
-- Metric: Award Period Budget Spent = SUM(DIRECT_COST + INDIRECT_COST) / SUM(AWARD_PERIOD_BUDGET)
--         over the award period's rows (AWARD_PERIOD_BUDGET sits on the period's first month only).
-- Period: HSU-1042 Year 2 = 2025-09-01 to 2026-08-31 (the sponsor's award year, not a fiscal year).
-- Expect: AtScale demo2 model, 2026-11-26: $1,091,999.98 of $1,400,000.00 = 78.0%. The same award
--         in the FY2026 window (2025-07-01 to 2026-06-30) reads $1,136,573.33, a different window.
-- ============================================================
SELECT
  p.AWARD_PERIOD_NAME,
  SUM(g.DIRECT_COST + g.INDIRECT_COST)                                         AS grant_expenditures,
  SUM(g.AWARD_PERIOD_BUDGET)                                                   AS award_period_budget,
  SUM(g.DIRECT_COST + g.INDIRECT_COST) / NULLIF(SUM(g.AWARD_PERIOD_BUDGET), 0) AS award_period_budget_spent
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY g
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD p
  ON p.AWARD_PERIOD_KEY = g.AWARD_PERIOD_KEY
WHERE p.AWARD_NUMBER = 'HSU-1042'
  AND p.PERIOD_NUMBER = 2
GROUP BY p.AWARD_PERIOD_NAME;

-- Contrast: the same award in the FY2026 window (the raw-SQL wrong answer).
-- Expect: AtScale demo2 model, 2026-11-26: $1,136,573.33.
SELECT SUM(g.DIRECT_COST + g.INDIRECT_COST) AS grant_expenditures_fy2026
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY g
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD p
  ON p.AWARD_PERIOD_KEY = g.AWARD_PERIOD_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = g.DATE_KEY
WHERE p.AWARD_NUMBER = 'HSU-1042'
  AND d.FISCAL_YEAR_NAME = 'FY2026';

-- ============================================================
-- NLQ 5: "Which colleges are growing and which are shrinking, fall over fall?"
-- Metric: Headcount Growth vs Prior Year = (Fall 2026 headcount - Fall 2025 headcount) / Fall 2025
--         headcount, each a single-term census (the model's ParallelPeriod on PRIOR_YEAR_TERM_KEY).
-- Expect: AtScale demo2 model, 2026-11-26: School of Computing & Data Science +8.7% (6,778 vs 6,236),
--         College of Engineering +4.3%, School of Business +2.8%, School of Nursing & Health
--         Sciences +2.8%, School of Public Policy +0.1%; College of Arts & Sciences -1.4%, College of
--         Fine Arts -3.0%, College of Education -4.5% (2,019 vs 2,113).
-- ============================================================
SELECT
  p.COLLEGE_NAME,
  SUM(CASE WHEN d.TERM_NAME = 'Fall 2026' THEN f.HEADCOUNT END) AS headcount_fall_2026,
  SUM(CASE WHEN d.TERM_NAME = 'Fall 2025' THEN f.HEADCOUNT END) AS headcount_fall_2025,
  (SUM(CASE WHEN d.TERM_NAME = 'Fall 2026' THEN f.HEADCOUNT END)
   - SUM(CASE WHEN d.TERM_NAME = 'Fall 2025' THEN f.HEADCOUNT END))
   / NULLIF(SUM(CASE WHEN d.TERM_NAME = 'Fall 2025' THEN f.HEADCOUNT END), 0) AS headcount_growth
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM p
  ON p.PROGRAM_KEY = f.PROGRAM_KEY
WHERE d.TERM_NAME IN ('Fall 2025', 'Fall 2026')
GROUP BY p.COLLEGE_NAME
ORDER BY headcount_growth DESC;

-- ============================================================
-- NLQ 6: "What is the six-year graduation rate for the Fall 2020 cohort?"
-- Metric: Six-Year Graduation Rate = SUM(GRADUATED_6YR) / SUM(COHORT_6YR_OBSERVABLE)
--         (only cohorts Fall 2020 and earlier are observable; younger cohorts carry 0 / 0).
-- Expect: AtScale demo2 model, 2026-11-26: 63.3% (4,459 of 7,048). In-State 64.1% (3,201 / 4,993),
--         International 62.5% (443 / 709), Out-of-State 60.6% (815 / 1,346).
-- ============================================================
SELECT
  res.RESIDENCY,
  SUM(r.GRADUATED_6YR)                                         AS graduated_in_six_years,
  SUM(r.COHORT_6YR_OBSERVABLE)                                 AS six_year_cohort_observable,
  SUM(r.GRADUATED_6YR) / NULLIF(SUM(r.COHORT_6YR_OBSERVABLE), 0) AS six_year_graduation_rate
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT r
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = r.DATE_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_RESIDENCY res
  ON res.RESIDENCY_KEY = r.RESIDENCY_KEY
WHERE d.TERM_NAME = 'Fall 2020'
GROUP BY ROLLUP (res.RESIDENCY)
ORDER BY res.RESIDENCY NULLS LAST;

-- ============================================================
-- NLQ 7: "How much sponsored research did we spend in FY2026, and from whom?"
-- Metric: Grant Expenditures = SUM(DIRECT_COST + INDIRECT_COST). FY2026 = 2025-07-01..2026-06-30.
-- Expect: AtScale demo2 model, 2026-11-26: $48,723,683.09 in total. By sponsor type: Federal
--         $43,666,034.02, State $2,116,167.61, Foundation $1,726,330.40, Industry $1,215,151.06.
-- ============================================================
SELECT
  p.SPONSOR_TYPE,
  SUM(g.DIRECT_COST + g.INDIRECT_COST) AS grant_expenditures
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY g
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD p
  ON p.AWARD_PERIOD_KEY = g.AWARD_PERIOD_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = g.DATE_KEY
WHERE d.FISCAL_YEAR_NAME = 'FY2026'
GROUP BY ROLLUP (p.SPONSOR_TYPE)
ORDER BY grant_expenditures DESC;

-- NLQ 7 by college (the fact's own COLLEGE_NAME, the College level of the Program Dimension).
-- Expect: AtScale demo2 model, 2026-11-26: College of Engineering $15,514,329.84, School of Nursing &
--         Health Sciences $9,369,363.27, School of Computing & Data Science $8,741,933.67, College of
--         Arts & Sciences $8,396,365.17 ... College of Fine Arts $302,242.38 (8 rows).
SELECT
  g.COLLEGE_NAME,
  SUM(g.DIRECT_COST + g.INDIRECT_COST) AS grant_expenditures
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY g
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = g.DATE_KEY
WHERE d.FISCAL_YEAR_NAME = 'FY2026'
GROUP BY g.COLLEGE_NAME
ORDER BY grant_expenditures DESC;

-- ============================================================
-- NLQ 8: "How is international enrollment doing, and what does it mean for tuition?"
-- Metrics: Census Headcount (per term), Tuition Revenue, Tuition per Credit Hour =
--          SUM(TUITION_REVENUE) / SUM(CREDIT_HOURS). Fall 2026 vs Fall 2025.
-- Expect: AtScale demo2 model, 2026-11-26: International 4,490 (Fall 2026) vs 4,727 (Fall 2025), -5.0%;
--         tuition $83,029,572.79 vs $85,202,300.83; $1,464.96 per credit hour in Fall 2026 against
--         $496.34 In-State and $1,324.04 Out-of-State.
-- ============================================================
SELECT
  res.RESIDENCY,
  d.TERM_NAME,
  SUM(f.HEADCOUNT)                                          AS census_headcount,
  SUM(f.TUITION_REVENUE)                                    AS tuition_revenue,
  SUM(f.TUITION_REVENUE) / NULLIF(SUM(f.CREDIT_HOURS), 0)   AS tuition_per_credit_hour
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_RESIDENCY res
  ON res.RESIDENCY_KEY = f.RESIDENCY_KEY
WHERE d.TERM_NAME IN ('Fall 2025', 'Fall 2026')
GROUP BY res.RESIDENCY, d.TERM_NAME
ORDER BY res.RESIDENCY, d.TERM_NAME;

-- ============================================================
-- NLQ 9: "Which programmes are growing fastest?"
-- Metric: Headcount Growth vs Prior Year by program, Fall 2026 vs Fall 2025 censuses.
-- Expect: AtScale demo2 model, 2026-11-26: Health Information Management +15.5% (515 vs 446),
--         MS Computer Science +12.6%, Data Science +11.1%, Electrical Engineering +10.8%,
--         Biomedical Engineering +10.4%.
-- ============================================================
SELECT
  p.PROGRAM_NAME,
  SUM(CASE WHEN d.TERM_NAME = 'Fall 2026' THEN f.HEADCOUNT END) AS headcount_fall_2026,
  SUM(CASE WHEN d.TERM_NAME = 'Fall 2025' THEN f.HEADCOUNT END) AS headcount_fall_2025,
  (SUM(CASE WHEN d.TERM_NAME = 'Fall 2026' THEN f.HEADCOUNT END)
   - SUM(CASE WHEN d.TERM_NAME = 'Fall 2025' THEN f.HEADCOUNT END))
   / NULLIF(SUM(CASE WHEN d.TERM_NAME = 'Fall 2025' THEN f.HEADCOUNT END), 0) AS headcount_growth
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM p
  ON p.PROGRAM_KEY = f.PROGRAM_KEY
WHERE d.TERM_NAME IN ('Fall 2025', 'Fall 2026')
GROUP BY p.PROGRAM_NAME
ORDER BY headcount_growth DESC NULLS LAST
LIMIT 10;

-- ============================================================
-- NLQ 10: "Fall 2026 headcount by campus (the Power BI and Excel table)"
-- Metric: Census Headcount, Fall 2026 census.
-- Expect: AtScale demo2 model, 2026-11-26: Harborview Main Campus 26,318; Harbor Downtown Campus 8,982;
--         Northshore Campus 3,476 (total 38,776).
-- ============================================================
SELECT
  c.CAMPUS_NAME,
  SUM(f.HEADCOUNT) AS census_headcount
FROM HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS f
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE d
  ON d.DATE_KEY = f.DATE_KEY
JOIN HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CAMPUS c
  ON c.CAMPUS_KEY = f.CAMPUS_KEY
WHERE d.TERM_NAME = 'Fall 2026'
GROUP BY c.CAMPUS_NAME
ORDER BY census_headcount DESC;

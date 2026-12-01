-- 06_tags.sql: harborview_university (snowflake)
-- Classification tags rendered from metadata/catalog.yaml. OPT-IN: needs tag
-- privileges. Run by hand after 05_metadata.sql.
-- Names are literal (as in 02_ddl.sql): run as-is with the warehouse CLI or a worksheet.

CREATE TAG IF NOT EXISTS pii ALLOWED_VALUES 'none', 'indirect', 'direct' COMMENT = 'Personal data class';
CREATE TAG IF NOT EXISTS sensitivity ALLOWED_VALUES 'public', 'internal', 'confidential', 'restricted' COMMENT = 'Data sensitivity';
CREATE TAG IF NOT EXISTS semantic_role ALLOWED_VALUES 'key', 'foreign_key', 'attribute', 'measure', 'time', 'flag' COMMENT = 'Column role in the star schema';
CREATE TAG IF NOT EXISTS data_role ALLOWED_VALUES 'fact', 'dimension', 'bridge' COMMENT = 'Table role in the star schema';
CREATE TAG IF NOT EXISTS synthetic ALLOWED_VALUES 'true', 'false' COMMENT = 'Synthetic demo data';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN DATE_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN DATE_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FULL_DATE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'time';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN DAY_OF_MONTH SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN DAY_OF_WEEK_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN IS_MONTH_END SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'flag';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN MONTH_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN MONTH_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN MONTH_OF_YEAR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN QUARTER_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN QUARTER_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN QUARTER_OF_YEAR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN YEAR_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN YEAR_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_YEAR_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_YEAR_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_QUARTER_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_QUARTER_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_QUARTER_OF_YEAR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_MONTH_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_MONTH_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN FISCAL_MONTH_OF_YEAR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN ACADEMIC_YEAR_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN ACADEMIC_YEAR_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN TERM_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN TERM_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN TERM_OF_YEAR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN TERM_TYPE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN PRIOR_YEAR_QUARTER_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN PRIOR_YEAR_MONTH_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN PRIOR_YEAR_DATE_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN PRIOR_FISCAL_YEAR_QUARTER_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN PRIOR_FISCAL_YEAR_MONTH_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_DATE MODIFY COLUMN PRIOR_YEAR_TERM_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CAMPUS SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CAMPUS MODIFY COLUMN CAMPUS_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CAMPUS MODIFY COLUMN CAMPUS_CODE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CAMPUS MODIFY COLUMN CAMPUS_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CAMPUS MODIFY COLUMN CAMPUS_TYPE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM MODIFY COLUMN PROGRAM_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM MODIFY COLUMN PROGRAM_CODE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM MODIFY COLUMN PROGRAM_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM MODIFY COLUMN COLLEGE_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM MODIFY COLUMN COLLEGE_CODE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_PROGRAM MODIFY COLUMN DEGREE_LEVEL SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CLASSIFICATION SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CLASSIFICATION MODIFY COLUMN CLASSIFICATION_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CLASSIFICATION MODIFY COLUMN STUDENT_LEVEL SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_CLASSIFICATION MODIFY COLUMN CLASSIFICATION SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_RESIDENCY SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_RESIDENCY MODIFY COLUMN RESIDENCY_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_RESIDENCY MODIFY COLUMN RESIDENCY SET TAG pii = 'indirect', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN AWARD_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN AWARD_NUMBER SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN AWARD_TITLE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN SPONSOR_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN SPONSOR_TYPE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN SPONSOR_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN COLLEGE_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN AWARD_START_DATE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN AWARD_END_DATE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN TOTAL_AWARD_AMOUNT SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD MODIFY COLUMN INDIRECT_COST_RATE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN AWARD_PERIOD_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN AWARD_PERIOD_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN AWARD_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN AWARD_NUMBER SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN AWARD_TITLE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN SPONSOR_TYPE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN SPONSOR_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN COLLEGE_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN PERIOD_NUMBER SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN PERIOD_START_DATE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN PERIOD_END_DATE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.DIM_AWARD_PERIOD MODIFY COLUMN PERIOD_BUDGET SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN ENROLLMENT_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN DATE_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN TERM_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN CAMPUS_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN PROGRAM_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN CLASSIFICATION_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN RESIDENCY_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN HEADCOUNT SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN CREDIT_HOURS SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN FTE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_ENROLLMENT_CENSUS MODIFY COLUMN TUITION_REVENUE SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN COHORT_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN DATE_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN COHORT_TERM_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN CAMPUS_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN COLLEGE_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN RESIDENCY_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN FTFT_COHORT_SIZE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN ALL_NEW_FIRST_YEARS SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN RETAINED_SECOND_FALL SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN GRADUATED_4YR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN COHORT_4YR_OBSERVABLE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN GRADUATED_6YR SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_RETENTION_COHORT MODIFY COLUMN COHORT_6YR_OBSERVABLE SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'measure';

ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN GRANT_ACTIVITY_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN DATE_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN AWARD_PERIOD_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN AWARD_KEY SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN COLLEGE_NAME SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN PERIOD_BUDGET_ALLOTMENT SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN AWARD_PERIOD_BUDGET SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN DIRECT_COST SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE HARBORVIEW_UNIVERSITY_DEMO.UNIVERSITY.FACT_GRANT_ACTIVITY MODIFY COLUMN INDIRECT_COST SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';


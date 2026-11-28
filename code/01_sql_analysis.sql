-- ============================================================================
-- Project: Ada Robot Pediatric Care Analysis
-- File: 01_sql_analysis.sql
-- Purpose: Descriptive & Diagnostic Statistics and Workforce Capacity Modeling (PostgreSQL)
-- ============================================================================

-- 1. Compare Global Assistive Robots vs. Traditional Therapy
SELECT 
    category,
    COUNT(*) AS systems_count,
    ROUND(AVG(est_session_cost_usd), 2) AS avg_session_cost_usd,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY est_session_cost_usd) AS median_session_cost_usd,
    ROUND(STDDEV_SAMP(est_session_cost_usd), 2) AS stddev_session_cost,
    ROUND(AVG(weekly_hours_delivered), 1) AS avg_weekly_hours,
    ROUND(AVG(reported_engagement_gain_pct), 1) AS avg_engagement_gain_pct
FROM global_robots_benchmarks
GROUP BY category;

-- 2. Regional Care Gap & Child Psychiatrist Shortage across 20 MENA+Turkey Countries
SELECT 
    income_group,
    COUNT(*) AS countries_count,
    ROUND(AVG(uncovered_care_gap_pct), 2) AS avg_care_gap_pct,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY uncovered_care_gap_pct) AS median_care_gap_pct,
    ROUND(STDDEV_SAMP(uncovered_care_gap_pct), 2) AS stddev_care_gap,
    ROUND(AVG(child_psychiatrists_per_100k), 2) AS avg_child_psychiatrists_100k
FROM mena_care_gap
GROUP BY income_group
ORDER BY avg_care_gap_pct DESC;

-- 3. Syria 2026 Special-Needs Care Gap & Specialist Capacity Scaling Joined with Local Context
SELECT 
    s.condition_name,
    s.all_ages_est_syria,
    s.target_youth_children_0_20,
    s.uncovered_gap_count,
    s.ada_recommended_modality,
    g.est_session_cost_usd AS local_trip_cost_usd,
    s.additional_specialists_needed_1on1,
    s.specialists_needed_with_ada_1to4,
    ROUND(((s.additional_specialists_needed_1on1 - s.specialists_needed_with_ada_1to4)::NUMERIC / s.additional_specialists_needed_1on1) * 100, 1) AS workforce_deficit_reduction_pct
FROM syria_care_projection s
LEFT JOIN global_robots_benchmarks g
    ON s.benchmark_ref_id = g.system_id;

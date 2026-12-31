-- EV Market Analysis | PostgreSQL
-- Run in ev_market_analysis database. Table: public.ev_data.
-- Dataset authenticity and price/range units are not independently verified.
-- Counts represent dataset records, not verified market sales.

-- PART 1: BASIC SQL
-- Q1. Display all records
SELECT * FROM ev_data;
-- Q2. Selected columns
SELECT make, model, electric_range FROM ev_data;
-- Q3. First 10 records (ordered by vehicle ID)
SELECT * FROM ev_data ORDER BY dol_vehicle_id LIMIT 10;
-- Q4. Delhi vehicles
SELECT * FROM ev_data WHERE state = 'Delhi';
-- Q5. Range greater than 200
SELECT * FROM ev_data WHERE electric_range > 200;
-- Q6. Unique manufacturers
SELECT DISTINCT make FROM ev_data;
-- Q7. Total EV records
SELECT COUNT(*) AS total_ev FROM ev_data;
-- Q8. Number of unique manufacturers
SELECT COUNT(DISTINCT make) AS total_manufacturers FROM ev_data;
-- Q9. Average positive electric range (zero treated as unknown)
SELECT ROUND(AVG(electric_range), 2) AS avg_range FROM ev_data WHERE electric_range > 0;
-- Q10. Top 5 vehicles by range
SELECT make, model, electric_range FROM ev_data ORDER BY electric_range DESC NULLS LAST LIMIT 5;

-- PART 2: BUSINESS ANALYSIS
-- Q1. Key business metrics
SELECT COUNT(*) AS total_ev,
       COUNT(DISTINCT make) AS total_manufacturers,
       COUNT(DISTINCT state) AS total_states,
       COUNT(DISTINCT (make, model)) AS total_models
FROM ev_data;

-- Q2. Top 5 manufacturers by EV count
SELECT make, COUNT(*) AS total_ev FROM ev_data
GROUP BY make ORDER BY total_ev DESC LIMIT 5;

-- Q3. States having more than 1000 EVs
SELECT state, COUNT(*) AS total_ev FROM ev_data
GROUP BY state HAVING COUNT(*) > 1000 ORDER BY total_ev DESC;

-- Q4. Percentage of each vehicle type
SELECT electric_vehicle_type, COUNT(*) AS total_ev,
       ROUND(COUNT(*) * 100.0 / NULLIF((SELECT COUNT(*) FROM ev_data), 0), 2) AS percentage
FROM ev_data GROUP BY electric_vehicle_type;

-- Q5. Price categories
-- Illustrative thresholds assuming INR; verify currency before interpreting.
SELECT make, model, base_msrp,
       CASE WHEN base_msrp IS NULL OR base_msrp <= 0 THEN 'Unknown'
            WHEN base_msrp < 1500000 THEN 'Budget'
            WHEN base_msrp <= 3000000 THEN 'Mid Range'
            ELSE 'Premium' END AS price_category
FROM ev_data;

-- Q6. Manufacturers with above-average electric range
SELECT make, ROUND(AVG(electric_range), 2) AS avg_range
FROM ev_data WHERE electric_range > 0 GROUP BY make
HAVING AVG(electric_range) > (SELECT AVG(electric_range) FROM ev_data WHERE electric_range > 0)
ORDER BY avg_range DESC;

-- Q7. Top three model ranks per manufacturer (includes ties)
WITH model_ranking AS (
    SELECT make, model, COUNT(*) AS total_ev,
           DENSE_RANK() OVER (PARTITION BY make ORDER BY COUNT(*) DESC) AS model_rank
    FROM ev_data GROUP BY make, model
)
SELECT * FROM model_ranking WHERE model_rank <= 3 ORDER BY make, model_rank;

-- Q8. Manufacturer percentage share of dataset records
SELECT make, COUNT(*) AS total_ev,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage_share
FROM ev_data GROUP BY make ORDER BY percentage_share DESC;

-- Q9. Leading manufacturer in each state (includes ties)
WITH state_ranking AS (
    SELECT state, make, COUNT(*) AS total_ev,
           DENSE_RANK() OVER (PARTITION BY state ORDER BY COUNT(*) DESC) AS brand_rank
    FROM ev_data GROUP BY state, make
)
SELECT state, make, total_ev FROM state_ranking WHERE brand_rank = 1 ORDER BY state;

-- Q10. Manufacturer average range versus overall average
SELECT make, ROUND(AVG(electric_range), 2) AS avg_range,
       ROUND((SELECT AVG(electric_range) FROM ev_data WHERE electric_range > 0), 2) AS overall_avg_range,
       ROUND(AVG(electric_range) - (SELECT AVG(electric_range) FROM ev_data WHERE electric_range > 0), 2) AS range_difference
FROM ev_data WHERE electric_range > 0 GROUP BY make ORDER BY range_difference DESC;

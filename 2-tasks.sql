USE pandemic;

-- 3
-- SELECT
--   e.entity_name     AS Entity,
--   e.iso_code        AS Code,
--   ROUND(AVG(c.cases), 2) AS avg_rabies,
--   MIN(c.cases)          AS min_rabies,
--   MAX(c.cases)          AS max_rabies,
--   SUM(c.cases)          AS sum_rabies
-- FROM cases_long c
-- JOIN entities e ON e.entity_id = c.entity_id
-- WHERE c.disease = 'rabies'
--   AND c.cases IS NOT NULL
-- GROUP BY e.entity_id, e.entity_name, e.iso_code
-- ORDER BY avg_rabies DESC
-- LIMIT 10;
-- end 3

-- 4 original
-- SELECT
--   Year,
--   STR_TO_DATE(CONCAT(Year, '-01-01'), '%Y-%m-%d') AS start_of_year,
--   CURDATE() AS current_dt,
--   TIMESTAMPDIFF(
--     YEAR,
--     STR_TO_DATE(CONCAT(Year, '-01-01'), '%Y-%m-%d'),
--     CURDATE()
--   ) AS years_difference
-- FROM infectious_cases
-- LIMIT 10;
-- end 4 original

-- 4 normalized
-- SELECT
--   c.year,
--   STR_TO_DATE(CONCAT(c.year, '-01-01'), '%Y-%m-%d') AS start_of_year,
--   CURDATE() AS current_dt,
--   TIMESTAMPDIFF(
--     YEAR,
--     STR_TO_DATE(CONCAT(c.year, '-01-01'), '%Y-%m-%d'),
--     CURDATE()
--   ) AS years_difference
-- FROM cases_long AS c
-- LIMIT 10;
-- end 4 normalized

-- 5
DROP FUNCTION IF EXISTS get_year_difference;

DELIMITER //

CREATE FUNCTION get_year_difference(input_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE start_date DATE;
  DECLARE years_diff INT;

  SET start_date = STR_TO_DATE(CONCAT(input_year, '-01-01'), '%Y-%m-%d');
  SET years_diff = TIMESTAMPDIFF(YEAR, start_date, CURDATE());

  RETURN years_diff;
END //

DELIMITER ;

-- Example:
SELECT
  c.year,
  get_year_difference(c.year) AS years_difference
FROM cases_long AS c
LIMIT 10;

-- end 5
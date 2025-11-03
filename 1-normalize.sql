USE pandemic;

CREATE TABLE entities (
  entity_id   INT PRIMARY KEY AUTO_INCREMENT,
  entity_name VARCHAR(120) NOT NULL,
  iso_code    VARCHAR(12) NULL,
  UNIQUE KEY uq_entities (entity_name, iso_code)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO entities (entity_name, iso_code)
SELECT DISTINCT Entity, Code
FROM infectious_cases;

CREATE TABLE cases_long (
  case_id   BIGINT PRIMARY KEY AUTO_INCREMENT,
  entity_id INT NOT NULL,
  year      INT NOT NULL,
  disease   VARCHAR(32) NOT NULL,
  cases     DOUBLE NULL,
  CONSTRAINT fk_cases_long_entity
    FOREIGN KEY (entity_id) REFERENCES entities(entity_id),
  UNIQUE KEY uq_case (entity_id, year, disease),
  KEY idx_lookup (year, disease)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 3) Заповнення cases_long (UNPIVOT через UNION ALL)
INSERT INTO cases_long (entity_id, year, disease, cases)
SELECT e.entity_id, ic.Year, 'yaws', ic.Number_yaws
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_yaws IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'polio', ic.polio_cases
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.polio_cases IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'guinea_worm', ic.cases_guinea_worm
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.cases_guinea_worm IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'rabies', ic.Number_rabies
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_rabies IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'malaria', ic.Number_malaria
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_malaria IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'hiv', ic.Number_hiv
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_hiv IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'tuberculosis', ic.Number_tuberculosis
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_tuberculosis IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'smallpox', ic.Number_smallpox
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_smallpox IS NOT NULL
UNION ALL
SELECT e.entity_id, ic.Year, 'cholera', ic.Number_cholera_cases
FROM infectious_cases ic
JOIN entities e ON e.entity_name = ic.Entity AND e.iso_code <=> ic.Code
WHERE ic.Number_cholera_cases IS NOT NULL;


USE pandemic

DROP TABLE IF EXISTS infectious_cases;
CREATE TABLE infectious_cases (
    Entity                  VARCHAR(64)      NOT NULL,
    Code                    VARCHAR(8)       NULL,
    Year                    SMALLINT         NOT NULL,
    Number_yaws             INT              NULL,
    polio_cases             INT              NULL,
    cases_guinea_worm       INT              NULL,
    Number_rabies           DOUBLE           NULL,
    Number_malaria          INT              NULL,
    Number_hiv              DOUBLE           NULL,
    Number_tuberculosis     DOUBLE           NULL,
    Number_smallpox         INT              NULL,
    Number_cholera_cases    INT              NULL,
    INDEX ix_year (Year)

);

-- 1) Довідник країн (нова таблиця)
DROP TABLE IF EXISTS entities;
CREATE TABLE entities (
  entity_id   INT AUTO_INCREMENT PRIMARY KEY,
  entity_name VARCHAR(64) NOT NULL,
  code        VARCHAR(8),
  UNIQUE KEY uq_entity_code (entity_name, code)
);

ALTER TABLE infectious_cases
ADD COLUMN entity_id INT;

UPDATE infectious_cases r
JOIN entities e
  ON r.Entity = e.entity_name AND (r.Code <=> e.code)
SET r.entity_id = e.entity_id;

ALTER TABLE infectious_cases
ADD CONSTRAINT fk_infectious_entity
FOREIGN KEY (entity_id) REFERENCES entities(entity_id);

ALTER TABLE infectious_cases
DROP COLUMN Entity,
DROP COLUMN Code;

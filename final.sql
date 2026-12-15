--------------------------------------------------------------------------------
-- Final Project: Analyzing Data with SQL (pets-data.db)
-- Covers: SELECT/WHERE/ORDER BY/GROUP BY, INNER and LEFT JOINs,
-- COUNT/SUM/AVG aggregations, and a Common Table Expression and Subquery comparisons.
--------------------------------------------------------------------------------

-- Query 1: Filter and Sort Selection (SELECT, WHERE, ORDER BY)
-- Purpose: To inspect cost procedure types and descriptions where
-- costs are ordered from most expensive to least expensive.
SELECT ProcedureType, ProcedureSubCode, Description, ProcedureCost
FROM procedures_details
WHERE ProcedureCost >= 50
AND Description IS NOT NULL
ORDER BY ProcedureCost DESC, ProcedureType ASC;


-- Query 2: Group Aggregation (GROUP BY, COUNT, AVG, SUM)
-- Purpose: To find procedure counts, average costs, and total costs using
-- ProcedureType to see which categories bring the most revenue.
SELECT ProcedureType, COUNT(*) AS total_sub_procedures, ROUND(AVG(ProcedureCost), 2) AS avg_procedure_cost, SUM(ProcedureCost) AS total_procedure_cost
FROM procedures_details
WHERE ProcedureType IS NOT NULL
GROUP BY ProcedureType
HAVING COUNT(*) >= 1
ORDER BY total_procedure_cost DESC;


-- Query 3: Inner Join with Aggregation
-- Purpose: Joining procedure history with procedure details and pets to measure
-- total procedure spending and procedure counts per pet.
SELECT p.PetID, p.Name AS pet_name, p.Kind AS species, COUNT(ph.ProcedureSubCode) AS procedure_count,
COALESCE(SUM(pd.ProcedureCost), 0) AS total_spent
FROM pets p
INNER JOIN procedures_history ph
ON p.PetID = ph.PetID
INNER JOIN procedures_details pd
ON ph.ProcedureType = pd.ProcedureType
AND ph.ProcedureSubCode = pd.ProcedureSubCode
GROUP BY p.PetID, p.Name, p.Kind
ORDER BY total_spent DESC;


-- Query 4: Left Join and Zero-Procedure Records
-- Purpose: Use a Left Join from pets to procedures_history where
-- recorded procedures still appear .
SELECT p.PetID, p.Name AS pet_name, p.Kind AS species, COUNT(ph.ProcedureSubCode) AS recorded_procedures, COALESCE(SUM(pd.ProcedureCost), 0) AS total_spent
FROM pets p
LEFT JOIN procedures_history ph
ON p.PetID = ph.PetID
LEFT JOIN procedures_details pd
ON ph.ProcedureType = pd.ProcedureType
AND ph.ProcedureSubCode = pd.ProcedureSubCode
GROUP BY p.PetID, p.Name, p.Kind
ORDER BY recorded_procedures ASC, p.PetID ASC;


-- Query 5: Common Table Expression and Subquery comparisons
-- Purpose: Calculate each ProcedureType's average cost then return
-- procedures where costs exceed the average cost across procedures.
WITH type_averages AS (
SELECT ProcedureType, COUNT(*) AS subcode_count, AVG(ProcedureCost) AS avg_type_cost
FROM procedures_details
WHERE ProcedureCost IS NOT NULL
GROUP BY ProcedureType
)
SELECT pd.ProcedureType, pd.ProcedureSubCode, pd.Description, pd.ProcedureCost, ROUND(ta.avg_type_cost, 2) AS avg_cost_for_type, ROUND(pd.ProcedureCost - ta.avg_type_cost, 2) AS diff_from_type_avg
FROM procedures_details pd
INNER JOIN type_averages ta
ON pd.ProcedureType = ta.ProcedureType
WHERE pd.ProcedureCost > (
SELECT AVG(ProcedureCost)
FROM procedures_details
WHERE ProcedureCost IS NOT NULL
)
ORDER BY pd.ProcedureCost DESC;
# Analyzing `pets-data.db` with SQL

## What This Project Is About
My goal is to use SQL in DBeaver on `pets-data.db` to answer the question: *How can SQL be used to find insights from a dataset?* This project helps me practice taking useful information from a database about pets, their owners, and their procedures.

## About the Data
- **Database:** `pets-data.db` opened in DBeaver.
- **Tables:**
  - `owners`: Information about pet owners.
  - `pets`: Details about each pet, such as `PetID`, `Name`, `Kind`, `Gender`, `Age`, and `OwnerID`.
  - `procedures_history`: Records of procedures done on pets, and dates.
  - `procedures_details`: Lists procedure types, descriptions, and costs.
- **Checking the Data:** I checked the table columns in DBeaver and looked for missing values or duplicates before running my queries.

## My SQL Queries
1. **Query 1 (`SELECT`, `WHERE`, `ORDER BY`):** Finds procedures that cost `50` or more with a description and sorts them from highest to lowest costs.
2. **Query 2 (`GROUP BY`, `COUNT`, `AVG`, `SUM`):** Groups the procedures by `ProcedureType` to see how many there are, the average cost, and the total cost for each type of procedure.
3. **Query 3 (`INNER JOIN` + `COUNT`/`SUM`):** Joins `pets`, `procedures_history`, and `procedures_details` to see how many procedures each pet had and the total cost of each one.
4. **Query 4 (`LEFT JOIN` + `COALESCE`):** Starts with `pets` and uses a `LEFT JOIN` so pets with no recorded procedures still show up.
5. **Query 5 (`CTE` + Subquery):** Calculates average costs per procedure type with a `CTE` and uses a subquery to compare procedure costs to the average. 

## What I Found
- **Patterns I Noticed:**  * General Surgeries had the highest amount at 19 general surgeries done as well as the most expensive surgery averaging at $312.53 per surgery. Dogs were also the most common pet to have with 18 dogs in the dataset having surgical records and 57 dogs in total. *
- **Anything Surprising:** * People love to name their dogs after food, biscuit, cookie, and candy were some of the most common names, as well as danger. General surgeries costs vary widely as well. Intestinal Anas cost $775 which is $462.47 above the $312.53 average, while Tail Dock Amputation is $250, $62.53 below the average. *
- **Answering My Question:** * Joining the `pets`, `procedures_history`, and `procedures_details` turned the Ids and subcodes into the clear names of the procedures, costs, and averages so i could clearly see whihc ones cost the most.*

## Credits & AI Use
- Course instructions from **Final Project: Analyzing Data with SQL** (TEDA 1021).
- I used AI (Gemini) to help organize and finalize this README and SQL queries.

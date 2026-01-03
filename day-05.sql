-- SQL Advent Calendar - Day 5
-- Title: Elf Vacation Status
-- Difficulty: medium
--
-- Question:
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--

-- Table Schema:
-- Table: elves
--   elf_id: INT
--   elf_name: VARCHAR
--
-- Table: vacations
--   elf_id: INT
--   start_date: DATE
--   return_date: DATE
--

-- My Solution:

SELECT
  --el.elf_id,
  el.elf_name,
  --vac.start_date,
  COALESCE(vac.return_date, 'Still resting') AS return_date
FROM
  elves AS el
FULL JOIN
  vacations AS vac
ON
  el.elf_id = vac.elf_id
WHERE TRUE
  --AND vac.start_date IS NOT NULL

-- SQL Advent Calendar - Day 3
-- Title: The Grinch's Best Pranks Per Target
-- Difficulty: hard
--
-- Question:
-- The Grinch has brainstormed a ton of pranks for Whoville, but he only wants to keep the top prank per target, with the highest evilness score. Return the most evil prank for each target. If two pranks have the same evilness, the more recently brainstormed wins.
--
-- The Grinch has brainstormed a ton of pranks for Whoville, but he only wants to keep the top prank per target, with the highest evilness score. Return the most evil prank for each target. If two pranks have the same evilness, the more recently brainstormed wins.
--

-- Table Schema:
-- Table: grinch_prank_ideas
--   prank_id: INTEGER
--   target_name: VARCHAR
--   prank_description: VARCHAR
--   evilness_score: INTEGER
--   created_at: TIMESTAMP
--

-- My Solution:

WITH cte AS (
  SELECT
    target_name,
    MAX(evilness_score) AS max_score
  FROM
    grinch_prank_ideas
  GROUP BY
    target_name
),
cte2 AS (
  SELECT
    cte.target_name,
    cte.max_score AS evilness_score,
    MAX(gpi.created_at) AS created_at
  FROM
    cte
  JOIN
    grinch_prank_ideas AS gpi
  ON
    gpi.target_name = cte.target_name 
    AND cte.max_score = gpi.evilness_score
  GROUP BY
    cte.target_name,
    cte.max_score
)
SELECT
  gpi.prank_id
FROM
  grinch_prank_ideas AS gpi
JOIN
  cte2
ON
  cte2.target_name = gpi.target_name
  AND cte2.evilness_score = gpi.evilness_score
  AND cte2.created_at = gpi.created_at

-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH cte AS (
  SELECT
    npnu.user_name,
    npnm.sent_at::date,
    COUNT(npnu.user_name) AS activity_cnt,
    RANK() OVER (PARTITION BY npnm.sent_at::date ORDER BY COUNT(npnu.user_name) DESC) AS rnk
  FROM
    npn_messages AS npnm
  JOIN
    npn_users AS npnu
  ON
    npnm.sender_id = npnu.user_id
  GROUP BY
    npnu.user_name,
    npnm.sent_at::date
  ORDER BY
    npnm.sent_at::date,
    activity_cnt DESC,
    npnu.user_name
)
SELECT
  user_name,
  sent_at,
  activity_cnt
FROM
  cte
WHERE TRUE
  AND rnk = 1

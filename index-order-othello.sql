-- index-order-othello.sql
-- Andrew's call (Dec 23, 2026): Othello leads the 2026 group in the Canada index.
-- Run AFTER index-order.sql. Absolute values by slug, so it is safe to re-run;
-- if index-order.sql is ever re-run afterwards, re-run this file too.
-- Annie (2027) keeps position 1; within 2026: Othello, then History, then Fiddler
-- (their previous relative order preserved).

UPDATE productions SET index_order = 2 WHERE slug = 'othello';  -- Othello (2026)
UPDATE productions SET index_order = 3 WHERE slug = 'the-history-of-the-jewish-people-in-54-minutes';  -- The History of the Jewish People…in 54 Minutes! (2026)
UPDATE productions SET index_order = 4 WHERE slug = 'fiddler-on-the-roof';  -- Fiddler on the Roof (2026)

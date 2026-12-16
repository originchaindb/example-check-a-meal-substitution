-- Check a meal substitution
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.meals (id TEXT PRIMARY KEY, backup TEXT, diet TEXT);

INSERT INTO unishop.meals VALUES ('Pasta', 'Rice', 'Plant'), ('Rice', NULL, 'Plant'), ('Soup', 'Fish', 'Plant'), ('Fish', NULL, 'Mixed');

SELECT id, backup
FROM unishop.meals
WHERE backup IS NOT NULL
ORDER BY id;

SELECT a.id, b.id
FROM unishop.meals a
JOIN unishop.meals b ON a.backup = b.id
WHERE a.diet <> b.diet;

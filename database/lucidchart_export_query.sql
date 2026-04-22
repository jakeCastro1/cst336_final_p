-- Lucidchart ERD import query for MySQL
-- Usage:
--   1) Load database/schema.sql in your MySQL DB.
--   2) In MySQL, run: SOURCE database/lucidchart_export_query.sql
--   3) Export/copy the result as CSV/TSV and import in Lucidchart:
--      +Shapes -> Entity Relationship -> Import -> From SQL database (MySQL)

SELECT
    'mysql' AS dbms,
    c.table_catalog,
    c.table_schema,
    c.table_name,
    c.column_name,
    c.ordinal_position,
    c.data_type,
    c.character_maximum_length,
    COALESCE(
        GROUP_CONCAT(
            DISTINCT tc.constraint_type
            ORDER BY tc.constraint_type
            SEPARATOR '; '
        ),
        ''
    ) AS constraint_type
FROM information_schema.columns AS c
LEFT JOIN information_schema.key_column_usage AS kcu
    ON c.table_schema = kcu.table_schema
    AND c.table_name = kcu.table_name
    AND c.column_name = kcu.column_name
LEFT JOIN information_schema.table_constraints AS tc
    ON kcu.constraint_schema = tc.constraint_schema
    AND kcu.table_schema = tc.table_schema
    AND kcu.table_name = tc.table_name
    AND kcu.constraint_name = tc.constraint_name
WHERE c.table_schema = DATABASE()
  AND c.table_name IN ('Users', 'Movies', 'Watchlist')
GROUP BY
    c.table_catalog,
    c.table_schema,
    c.table_name,
    c.column_name,
    c.ordinal_position,
    c.data_type,
    c.character_maximum_length
ORDER BY c.table_name, c.ordinal_position;

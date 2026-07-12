-- See columns for all four tables
SELECT 
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'student_data'
ORDER BY table_name, ordinal_position;

-- ============================================
-- STEP 1: Run this in Supabase SQL Editor
-- Go to: https://supabase.com/dashboard/project/ynrwbezrioihpusfnzfw/sql/new
-- ============================================

-- Create connect_data table matching the CSV structure
DROP TABLE IF EXISTS connect_data;

CREATE TABLE connect_data (
    reference_id BIGINT PRIMARY KEY,
    deposit_status VARCHAR(10),
    assigned VARCHAR(500),
    received_at TIMESTAMP,
    university VARCHAR(100),
    i20_status VARCHAR(10),
    created_at BIGINT,
    modified_at BIGINT
);

-- Verify table created
SELECT table_name, table_type 
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_name = 'connect_data';

-- After running this, go to Table Editor > connect_data > Import CSV
-- Upload: C:\Users\hamma\OneDrive\Desktop\internship\Copy of Connect - SLUConnect.csv

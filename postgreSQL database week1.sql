-- ============================================
-- STEP 1: SET SCHEMA
-- ============================================
SET search_path TO student_data;

-- ============================================
-- STEP 2: CREATE CONNECT DATA TABLE
-- ============================================
CREATE TABLE connect_data (
    reference_id BIGINT PRIMARY KEY,
    deposit_status VARCHAR(10) NOT NULL,
    assigned VARCHAR(255),
    received_at TIMESTAMP,
    university VARCHAR(100),
    i20_status VARCHAR(10) NOT NULL,
    created_at TIMESTAMP,
    modified_at TIMESTAMP,
    data_quality_flag VARCHAR(50),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_connect_deposit ON connect_data(deposit_status);
CREATE INDEX idx_connect_i20 ON connect_data(i20_status);
CREATE INDEX idx_connect_assigned ON connect_data(assigned);
CREATE INDEX idx_connect_received ON connect_data(received_at);

-- ============================================
-- STEP 3: CREATE SEVIS DATA TABLE
-- ============================================
CREATE TABLE sevis_data (
    sevis_id VARCHAR(20) PRIMARY KEY,
    nonimmigrant_id VARCHAR(20),
    fin_id VARCHAR(20),
    sevis_status VARCHAR(20) NOT NULL,
    class_of_admission VARCHAR(10),
    surname VARCHAR(100),
    given_name VARCHAR(100),
    country_of_birth VARCHAR(100),
    date_of_birth DATE,
    country_of_citizenship VARCHAR(100),
    gender VARCHAR(10),
    email VARCHAR(255),
    education_level VARCHAR(50),
    major_1_description VARCHAR(100),
    major_2_description VARCHAR(100),
    program_start_date DATE,
    program_end_date DATE,
    tuition_fees DECIMAL(12,2),
    living_expenses DECIMAL(12,2),
    dependent_expenses DECIMAL(12,2),
    other_costs DECIMAL(12,2),
    student_personal_funds DECIMAL(12,2),
    funds_from_school DECIMAL(12,2),
    funds_from_other_sources DECIMAL(12,2),
    school_name VARCHAR(100),
    i20_issue_reason VARCHAR(50),
    created_at TIMESTAMP,
    modified_at TIMESTAMP,
    data_quality_flag VARCHAR(50),
    date_validation_status VARCHAR(20),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_sevis_citizenship ON sevis_data(country_of_citizenship);
CREATE INDEX idx_sevis_education ON sevis_data(education_level);
CREATE INDEX idx_sevis_major ON sevis_data(major_1_description);
CREATE INDEX idx_sevis_gender ON sevis_data(gender);
CREATE INDEX idx_sevis_program_dates ON sevis_data(program_start_date, program_end_date);

-- ============================================
-- STEP 4: CREATE MAPPING TABLE
-- ============================================
CREATE TABLE student_system_mapping (
    mapping_id SERIAL PRIMARY KEY,
    reference_id BIGINT NOT NULL,
    sevis_id VARCHAR(20) NOT NULL,
    fin_id VARCHAR(20),
    mapping_method VARCHAR(50),
    confidence_score DECIMAL(3,2),
    mapped_by VARCHAR(100),
    mapped_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(reference_id, sevis_id)
);

ALTER TABLE student_system_mapping
    ADD CONSTRAINT fk_connect FOREIGN KEY (reference_id) REFERENCES connect_data(reference_id);

ALTER TABLE student_system_mapping
    ADD CONSTRAINT fk_sevis FOREIGN KEY (sevis_id) REFERENCES sevis_data(sevis_id);

-- ============================================
-- STEP 5: CREATE DATA QUALITY LOG TABLE
-- ============================================
CREATE TABLE data_quality_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    column_name VARCHAR(100),
    issue_type VARCHAR(50) NOT NULL,
    issue_description TEXT,
    affected_records INTEGER,
    severity VARCHAR(20),
    resolution_action TEXT,
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    detected_by VARCHAR(100)
);

CREATE INDEX idx_dq_issue_type ON data_quality_log(issue_type);
CREATE INDEX idx_dq_severity ON data_quality_log(severity);
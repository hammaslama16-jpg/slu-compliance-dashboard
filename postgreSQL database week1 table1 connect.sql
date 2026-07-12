DROP TABLE IF EXISTS student_data.connect_staging;

CREATE TABLE student_data.connect_staging (
    Reference_ID BIGINT,
    Bank_Statement VARCHAR(3),
    Sponsor_Letter VARCHAR(3),
    Passport VARCHAR(3),
    Deposit_Status VARCHAR(10),
    Total_Funding_Amt VARCHAR(3),
    Cost_To_Issue_I_20 VARCHAR(3),
    Main_Status VARCHAR(3),
    Assigned VARCHAR(500),
    Recieved_At VARCHAR(50),
    University VARCHAR(100),
    Date_of_Review VARCHAR(3),
    Addtl_Financial VARCHAR(3),
    Tuition_and_Fees VARCHAR(3),
    Est_books_supplies_insurance VARCHAR(3),
    Est_Living_Expenses VARCHAR(3),
    Total_Scholarship VARCHAR(3),
    I_20_Status VARCHAR(10),
    Deposit_Date VARCHAR(3),
    English_Language_Requirement VARCHAR(3),
    ELC_Reply_Form_Status VARCHAR(3),
    ELC_Summer_Student_Response VARCHAR(3),
    Created_At VARCHAR(20),
    Modified_At VARCHAR(20)
);
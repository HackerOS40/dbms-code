-- Step 1: Create sample tables (only if not already created)
CREATE TABLE O_RollCall (
   RollNo NUMBER PRIMARY KEY,
   Name VARCHAR2(50),
   AttendanceDate DATE
);

CREATE TABLE N_RollCall (
   RollNo NUMBER,
   Name VARCHAR2(50),
   AttendanceDate DATE
);

-- Step 2: Insert sample data into N_RollCall
INSERT INTO N_RollCall VALUES (101, 'Amit', SYSDATE);
INSERT INTO N_RollCall VALUES (102, 'Neha', SYSDATE);
INSERT INTO N_RollCall VALUES (103, 'Ravi', SYSDATE);

-- Old table already has one student
INSERT INTO O_RollCall VALUES (101, 'Amit', SYSDATE);

COMMIT;

-- Step 3: PL/SQL block using parameterized cursor
DECLARE
   CURSOR c_check(p_rollno NUMBER) IS
      SELECT 1 FROM O_RollCall WHERE RollNo = p_rollno;

   CURSOR c_new IS
      SELECT RollNo, Name, AttendanceDate FROM N_RollCall;

   v_exists NUMBER;
BEGIN
   FOR rec IN c_new LOOP
      -- check record in O_RollCall
      OPEN c_check(rec.RollNo);
      FETCH c_check INTO v_exists;

      IF c_check%NOTFOUND THEN
         INSERT INTO O_RollCall (RollNo, Name, AttendanceDate)
         VALUES (rec.RollNo, rec.Name, rec.AttendanceDate);
         DBMS_OUTPUT.PUT_LINE('Inserted RollNo: ' || rec.RollNo);
      ELSE
         DBMS_OUTPUT.PUT_LINE('Skipped RollNo: ' || rec.RollNo);
      END IF;

      CLOSE c_check;
   END LOOP;
END;
/
SELECT * FROM O_RollCall;
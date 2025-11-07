-- Student Marks Table
CREATE TABLE Stud_Marks(
    Roll        NUMBER PRIMARY KEY,
    Name        VARCHAR2(50),
    Total_Marks NUMBER
);

-- Result Table
CREATE TABLE Result(
    Roll   NUMBER,
    Name   VARCHAR2(50),
    Class  VARCHAR2(30)
);

CREATE OR REPLACE PROCEDURE proc_Grade(
    p_roll   IN NUMBER,
    p_name   IN VARCHAR2,
    p_marks  IN NUMBER
) IS
    v_class VARCHAR2(30);
BEGIN
    -- Categorization Logic
    IF p_marks BETWEEN 990 AND 1500 THEN
        v_class := 'Distinction';
    ELSIF p_marks BETWEEN 900 AND 989 THEN
        v_class := 'First Class';
    ELSIF p_marks BETWEEN 825 AND 899 THEN
        v_class := 'Higher Second Class';
    ELSE
        v_class := 'Not Categorized';
    END IF;

    -- Insert into Result Table
    INSERT INTO Result(Roll, Name, Class)
    VALUES(p_roll, p_name, v_class);

    DBMS_OUTPUT.PUT_LINE('Student ' || p_name || 
                         ' | Marks: ' || p_marks || 
                         ' | Class: ' || v_class);
END;
/
INSERT INTO Stud_Marks VALUES (1, 'Amit', 1200);
INSERT INTO Stud_Marks VALUES (2, 'Riya', 950);
INSERT INTO Stud_Marks VALUES (3, 'Karan', 870);
INSERT INTO Stud_Marks VALUES (4, 'Sneha', 700);

COMMIT;
BEGIN
    -- Clear old results
    DELETE FROM Result;

    -- Loop through students and call procedure
    FOR rec IN (SELECT Roll, Name, Total_Marks FROM Stud_Marks) LOOP
        proc_Grade(rec.Roll, rec.Name, rec.Total_Marks);
    END LOOP;
END;
/

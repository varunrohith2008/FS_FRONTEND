DROP DATABASE IF EXISTS strangersteve;
CREATE DATABASE IF NOT EXISTS strangersteve;
USE strangersteve;


CREATE TABLE casting  (
  user_id VARCHAR(5) PRIMARY KEY,
  cast_name VARCHAR(20),
  role_name VARCHAR(20),
  age INT,
  call_sheet VARCHAR(20)
);

INSERT INTO casting (user_id, cast_name, role_name, age, call_sheet)
VALUES
("s1", "Eleven", "Psychic", 19, "50"),
("s2", "Mike", "Leader", 20, "60"),
("s3", "Dustin", "Inventor", 19, "55"),
("s4", "Lucas", "Scout", 20, "50"),
("s5", "Will", "Sensitive", 19, "45");

-- Create dop table
CREATE TABLE dop(
 id INT,
 eq_name VARCHAR(20),
 unit INT
);

INSERT INTO dop (id, eq_name, unit) VALUES
(1, "Camera", 5),
(2, "Lens Kit", 18),
(3, "Light Rigs", 12),
(4, "Drone", 3);

-- Now create salary table with foreign key
CREATE TABLE salary(
  user_id VARCHAR(5),
  salary_amount VARCHAR(30),
  INDEX(user_id),
  FOREIGN KEY (user_id) REFERENCES casting(user_id)
);

INSERT INTO salary(user_id, salary_amount)
VALUES
("s1", "3L"),
("s2", "2L"),
("s3", "1.8L"),
("s4", "1.8L"),
("s5", "1.5L");

-- Create attendance table
CREATE TABLE attendance(
  cast_name VARCHAR(30),
  attendie VARCHAR(30)
);

INSERT INTO attendance (cast_name, attendie) VALUES
("Eleven", "Present"),
("Mike", "Present"),
("Dustin", "Absent"),
("Lucas", "Present"),
("Will", "Present");

-- Create technicians table (corrected spelling from 'techinicians')
CREATE TABLE technicians(
  t_name VARCHAR(30),
  field_name VARCHAR(30)
);

INSERT INTO technicians (t_name, field_name) VALUES
("Hopper", "Stunt Coordinator"),
("Joyce", "Costume"),
("Murray", "Sound"),
("Argyle", "Lighting"),
("Bob", "Editing"),
("Sam", "Camera"),
("Nina", "Makeup"),
("Alexei", "VFX"),
("Owens", "Designer");

-- Select all from casting
SELECT * FROM casting;
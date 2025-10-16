CREATE DATABASE IF NOT EXISTS `Interview_Evaluation`;

USE `Interview_Evaluation`;

-- Tabel Candidates tanpa OverallAssessment
CREATE TABLE IF NOT EXISTS `Candidates` (
    CandidateID INT PRIMARY KEY,
    CandidateName VARCHAR(255),
    UniqueSkills VARCHAR(255)
);

-- Tabel Interviews dengan OverallAssessment
CREATE TABLE IF NOT EXISTS `Interviews` (
    InterviewID INT PRIMARY KEY,
    CandidateID INT,
    JobTitle VARCHAR(255),
    InterviewDate DATE,
    Interviewer VARCHAR(255),
    OverallAssessment VARCHAR(50),
    FOREIGN KEY (CandidateID) REFERENCES `Candidates`(CandidateID)
);

CREATE TABLE IF NOT EXISTS `Competencies` (
    CompetencyID INT PRIMARY KEY,
    InterviewID INT,
    CompetencyName VARCHAR(255),
    CandidateRating VARCHAR(50),
    JobRelevancy VARCHAR(50),
    FOREIGN KEY (InterviewID) REFERENCES `Interviews`(InterviewID)
);

CREATE TABLE IF NOT EXISTS `WorkExperiences` (
    ExperienceID INT PRIMARY KEY,
    CandidateID INT,
    WorkExperienceRating VARCHAR(50),
    WorkExperienceDescription TEXT,
    FOREIGN KEY (CandidateID) REFERENCES `Candidates`(CandidateID)
);

CREATE TABLE IF NOT EXISTS `KSAs` (
    KSAID INT PRIMARY KEY,
    CandidateID INT,
    KSARating VARCHAR(50),
    KSADescription TEXT,
    FOREIGN KEY (CandidateID) REFERENCES `Candidates`(CandidateID)
);

-- Data Candidates tanpa OverallAssessment
INSERT INTO `Candidates` (CandidateID, CandidateName, UniqueSkills) VALUES
(1, 'John Doe', 'Expert in Java'),
(2, 'Alice Brown', 'Creativity'),
(3, 'Bob Johnson', 'Python Expertise'),
(4, 'Maria Lopez', 'Leadership'),
(5, 'Michael Green', 'Mechanical Design');

-- Data Interviews dengan OverallAssessment
INSERT INTO `Interviews` (InterviewID, CandidateID, JobTitle, InterviewDate, Interviewer, OverallAssessment) VALUES
(1, 1, 'Developer', '2024-12-01', 'Jane Smith', 'Strong'),
(2, 2, 'Designer', '2024-12-05', 'Mark Davis', 'Average'),
(3, 3, 'Data Analyst', '2024-12-06', 'Susan Lee', 'Average'),
(4, 4, 'Manager', '2024-12-07', 'Paul Adams', 'Strong'),
(5, 5, 'Engineer', '2024-12-08', 'Emily Clark', 'Average');

INSERT INTO `Competencies` (CompetencyID, InterviewID, CompetencyName, CandidateRating, JobRelevancy) VALUES
(1, 1, 'Communication', 'Strong', 'Very Relevant'),
(2, 1, 'Problem Solving/Decision Making', 'Average', 'Very Relevant'),
(3, 1, 'Building Trust', 'Strong', 'Very Relevant'),
(4, 1, 'Conflict Resolution', 'Average', 'Very Relevant'),
(5, 1, 'Teamwork', 'Strong', 'Very Relevant'),
(6, 1, 'Student/Customer Oriented', 'Strong', 'Very Relevant'),
(7, 2, 'Communication', 'Strong', 'Very Relevant'),
(8, 2, 'Problem Solving/Decision Making', 'Average', 'Relevant'),
(9, 2, 'Building Trust', 'Average', 'Relevant'),
(10, 2, 'Conflict Resolution', 'Average', 'Relevant'),
(11, 2, 'Teamwork', 'Strong', 'Very Relevant'),
(12, 2, 'Student/Customer Oriented', 'Strong', 'Very Relevant'),
(13, 3, 'Communication', 'Average', 'Relevant'),
(14, 3, 'Problem Solving/Decision Making', 'Strong', 'Very Relevant'),
(15, 3, 'Building Trust', 'Strong', 'Relevant'),
(16, 3, 'Conflict Resolution', 'Average', 'Relevant'),
(17, 3, 'Teamwork', 'Strong', 'Very Relevant'),
(18, 3, 'Student/Customer Oriented', 'Average', 'Relevant'),
(19, 4, 'Communication', 'Strong', 'Relevant'),
(20, 4, 'Problem Solving/Decision Making', 'Strong', 'Very Relevant'),
(21, 4, 'Building Trust', 'Strong', 'Very Relevant'),
(22, 4, 'Conflict Resolution', 'Strong', 'Very Relevant'),
(23, 4, 'Teamwork', 'Strong', 'Very Relevant'),
(24, 4, 'Student/Customer Oriented', 'Strong', 'Very Relevant'),
(25, 5, 'Communication', 'Weak', 'Relevant'),
(26, 5, 'Problem Solving/Decision Making', 'Average', 'Relevant'),
(27, 5, 'Building Trust', 'Strong', 'Relevant'),
(28, 5, 'Conflict Resolution', 'Strong', 'Relevant'),
(29, 5, 'Teamwork', 'Weak', 'Relevant'),
(30, 5, 'Student/Customer Oriented', 'Weak', 'Relevant');

INSERT INTO `WorkExperiences` (ExperienceID, CandidateID, WorkExperienceDescription, WorkExperienceRating) VALUES
(1, 1, '5 years in software development', 'Strong'),
(2, 2, '3 years in graphic design', 'Average'),
(3, 3, '7 years in data analysis', 'Strong'),
(4, 4, '10 years in team management', 'Strong'),
(5, 5, '4 years in mechanical engineering', 'Average');

INSERT INTO `KSAs` (KSAID, CandidateID, KSARating, KSADescription) VALUES
(1, 1, 'Strong', 'Strong in algorithms'),
(2, 2, 'Strong', 'Expert in design tools'),
(3, 3, 'Average', 'Strong communicator'),
(4, 4, 'Strong', 'Excellent communicator'),
(5, 5, 'Average', 'Expert in CAD tools');

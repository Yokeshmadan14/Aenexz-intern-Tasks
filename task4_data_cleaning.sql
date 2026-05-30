-- Dataset : Titanic – Machine Learning from Disaster (Kaggle)
-- Link    : https://www.kaggle.com/competitions/titanic
-- ================================================================


DROP TABLE IF EXISTS titanic_raw;

CREATE TABLE titanic_raw (
    PassengerId   INTEGER,
    Survived      INTEGER, 
    Pclass        INTEGER,  
    Name          TEXT,
    Sex           TEXT,
    Age           REAL,     
    SibSp         INTEGER,   
    Parch         INTEGER,  
    Ticket        TEXT,
    Fare          REAL,
    Cabin         TEXT,     
    Embarked      TEXT       
);


INSERT INTO titanic_raw VALUES
(1,  0, 3, 'Braund, Mr. Owen Harris',              'male',   22.0, 1, 0, 'A/5 21171', 7.25,   NULL,  'S'),
(2,  1, 1, 'Cumings, Mrs. John Bradley',           'female', 38.0, 1, 0, 'PC 17599',  71.28,  'C85', 'C'),
(3,  1, 3, 'Heikkinen, Miss. Laina',               'female', 26.0, 0, 0, 'STON/O2',   7.92,   NULL,  'S'),
(4,  1, 1, 'Futrelle, Mrs. Jacques Heath',         'female', 35.0, 1, 0, '113803',    53.10,  'C123','S'),
(5,  0, 3, 'Allen, Mr. William Henry',             'male',   35.0, 0, 0, '373450',    8.05,   NULL,  'S'),
(6,  0, 3, 'Moran, Mr. James',                     'male',   NULL, 0, 0, '330877',    8.46,   NULL,  'Q'),
(7,  0, 1, 'McCarthy, Mr. Timothy J',              'male',   54.0, 0, 0, '17463',     51.86,  'E46', 'S'),
(8,  0, 3, 'Palsson, Master. Gosta Leonard',       'male',   2.0,  3, 1, '349909',    21.07,  NULL,  'S'),
(9,  1, 3, 'Johnson, Mrs. Oscar W',                'female', 27.0, 0, 2, '347742',    11.13,  NULL,  'S'),
(10, 1, 2, 'Nasser, Mrs. Nicholas',                'female', 14.0, 1, 0, '237736',    30.07,  NULL,  'C'),
(11, 1, 3, 'Sandstrom, Miss. Marguerite Rut',      'female', 4.0,  1, 1, 'PP 9549',   16.70,  'G6',  'S'),
(12, 1, 1, 'Bonnell, Miss. Elizabeth',             'female', 58.0, 0, 0, '113783',    26.55,  'C103','S'),
(13, 0, 3, 'Saundercock, Mr. William Henry',       'male',   20.0, 0, 0, 'A/5. 2151', 8.05,   NULL,  'S'),
(14, 0, 3, 'Andersson, Mr. Anders Johan',          'male',   39.0, 1, 5, '347082',    31.27,  NULL,  'S'),
(15, 0, 3, 'Vestrom, Miss. Hulda Amanda Adolfina', 'female', 14.0, 0, 0, '350406',    7.85,   NULL,  'S'),
(16, 1, 2, 'Hewlett, Mrs. Mary D Kingcome',        'female', 55.0, 0, 0, '248706',    16.00,  NULL,  'S'),
(17, 0, 3, 'Rice, Master. Eugene',                 'male',   2.0,  4, 1, '382652',    29.12,  NULL,  'Q'),
(18, 1, 2, 'Williams, Mr. Charles Eugene',         'male',   NULL, 0, 0, '244373',    13.00,  NULL,  'S'),
(19, 0, 3, 'Vander Planke, Mrs. Julius',           'female', 31.0, 1, 0, '345763',    18.00,  NULL,  'S'),
(20, 1, 3, 'Masselmani, Mrs. Fatima',              'female', NULL, 0, 0, '2649',      7.22,   NULL,  'C'),
(21, 0, 2, 'Fynney, Mr. Joseph J',                 'male',   35.0, 0, 0, '239865',    26.00,  NULL,  'S'),
(22, 1, 2, 'Beesley, Mr. Lawrence',                'male',   34.0, 0, 0, '248698',    13.00,  'D56', 'S'),
(23, 1, 3, 'McGowan, Miss. Anna "Annie"',          'female', 15.0, 0, 0, '330923',    8.03,   NULL,  'Q'),
(24, 1, 1, 'Sloper, Mr. William Thompson',         'male',   28.0, 0, 0, 'PC 17476',  35.50,  'A6',  'S'),
(25, 0, 3, 'Palsson, Miss. Torborg Danira',        'female', 8.0,  3, 1, '349909',    21.07,  NULL,  'S'),
(26, 1, 3, 'Asplund, Mrs. Carl Oscar',             'female', 38.0, 1, 5, '347077',    31.39,  NULL,  'S'),
(27, 0, 3, 'Emir, Mr. Farred Chehab',              'male',   NULL, 0, 0, '2631',      7.22,   NULL,  'C'),
(28, 0, 1, 'Fortune, Mr. Charles Alexander',       'male',   19.0, 3, 2, '19950',     263.00, 'C23', 'S'),
(29, 1, 3, 'O''Dwyer, Miss. Ellen "Nellie"',       'female', NULL, 0, 0, '330959',    7.88,   NULL,  'Q'),
(30, 0, 3, 'Todoroff, Mr. Lalio',                  'male',   NULL, 0, 0, '349216',    7.90,   NULL,  'S'),
(31, 0, 3, '  Braund, Mr. Owen Harris  ', 'MALE',   22.0, 1, 0, 'A/5 21171', 7.25, NULL, 's'), 
(32, 1, 2, 'Beesley, Mr. Lawrence',       'male',   34.0, 0, 0, '248698',    13.00,'D56', 'S'),  
(33, 1, 3, 'Unknown Passenger',           'female', -5.0, 0, 0, '999999',    -1.0, NULL,  'X'),  
(34, 0, 9, 'Ghost, Mr. Nobody',           'male',   200.0,0, 0, '000000',    0.0,  NULL,  'Z');  


SELECT * FROM titanic_raw;

SELECT COUNT(*) AS total_rows FROM titanic_raw;

SELECT COUNT(*) AS missing_age FROM titanic_raw WHERE Age IS NULL;

SELECT COUNT(*) AS missing_cabin FROM titanic_raw WHERE Cabin IS NULL;

SELECT * FROM titanic_raw WHERE Pclass NOT IN (1, 2, 3);

SELECT * FROM titanic_raw WHERE Age < 0 OR Fare < 0;

SELECT * FROM titanic_raw WHERE Embarked NOT IN ('C', 'Q', 'S');

SELECT Name, Ticket, COUNT(*) AS duplicate_count
FROM titanic_raw
GROUP BY Name, Ticket
HAVING COUNT(*) > 1;


DROP TABLE IF EXISTS titanic_clean;

CREATE TABLE titanic_clean (
    PassengerId   INTEGER PRIMARY KEY,
    Survived      INTEGER,
    Pclass        INTEGER,
    Name          TEXT,
    Sex           TEXT,
    Age           REAL,
    SibSp         INTEGER,
    Parch         INTEGER,
    Ticket        TEXT,
    Fare          REAL,
    Cabin         TEXT,
    Embarked      TEXT,
    AgeGroup      TEXT    
);


INSERT INTO titanic_clean
SELECT

    PassengerId,

    Survived,

    Pclass,

    TRIM(Name)                                       AS Name,

    LOWER(Sex)                                       AS Sex,

    COALESCE(Age, (SELECT ROUND(AVG(Age), 1)
                   FROM titanic_raw
                   WHERE Age IS NOT NULL))           AS Age,

    SibSp,

    Parch,

    Ticket,

    Fare,

    COALESCE(Cabin, 'Unknown')                       AS Cabin,

    UPPER(Embarked)                                  AS Embarked,

    CASE
        WHEN Age < 13              THEN 'Child'
        WHEN Age BETWEEN 13 AND 59 THEN 'Adult'
        WHEN Age >= 60             THEN 'Senior'
        ELSE                            'Adult'  
    END                                              AS AgeGroup

FROM titanic_raw

WHERE Pclass IN (1, 2, 3)

AND (Age IS NULL OR Age > 0)

AND Fare >= 0

AND UPPER(Embarked) IN ('C', 'Q', 'S')

AND PassengerId IN (
    SELECT MIN(PassengerId)
    FROM titanic_raw
    GROUP BY TRIM(Name), Ticket
);



SELECT * FROM titanic_clean;

SELECT COUNT(*) AS clean_rows FROM titanic_clean;

SELECT COUNT(*) AS null_age_after_clean FROM titanic_clean WHERE Age IS NULL;

SELECT COUNT(*) AS null_cabin_after_clean FROM titanic_clean WHERE Cabin IS NULL;

SELECT DISTINCT Sex FROM titanic_clean;

SELECT DISTINCT Embarked FROM titanic_clean;

SELECT AgeGroup, COUNT(*) AS count
FROM titanic_clean
GROUP BY AgeGroup;


SELECT
    COUNT(*)                                              AS total_passengers,
    SUM(CASE WHEN Survived = 1 THEN 1 ELSE 0 END)        AS survived,
    SUM(CASE WHEN Survived = 0 THEN 1 ELSE 0 END)        AS did_not_survive,
    ROUND(AVG(Age), 1)                                    AS avg_age,
    ROUND(MIN(Age), 1)                                    AS youngest,
    ROUND(MAX(Age), 1)                                    AS oldest,
    ROUND(AVG(Fare), 2)                                   AS avg_fare
FROM titanic_clean;


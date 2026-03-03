CREATE DATABASE StudentDB;
USE StudentDB;

-- Strongest Subject Each Student

SELECT 
  StudentID,
  Gender,
  MathScore,
  ReadingScore,
  WritingScore,
    CASE
      WHEN Mathscore >= ReadingScore AND Mathscore >= WritingScore THEN 'Math'
      WHEN ReadingScore >= WritingScore AND ReadingScore >= MathScore THEN 'Reading'
      ELSE 'Writing'
	END AS BestSubject
FROM studentsperformance;

-- Students Scored Equally

SELECT 
  StudentID, Gender, MathScore, ReadingScore, WritingScore
FROM StudentsPerformance
WHERE MathScore = ReadingScore AND ReadingScore = WritingScore;

-- Eligible For Scholarship

SELECT 
  StudentID, Gender, Lunch, MathScore, ReadingScore, WritingScore
FROM StudentsPerformance
WHERE Lunch = 'Free/Reduced'
AND MathScore >= 85 AND ReadingScore >= 85 AND WritingScore >= 85;

-- Performance Based Band

SELECT 
  CASE
   WHEN (MathScore + ReadingScore + WritingScore)/3 >= 90 THEN 'Excellent'
   WHEN (MathScore + ReadingScore + WritingScore)/3 >= 75 THEN 'Good'
   WHEN (MathScore + ReadingScore + WritingScore)/3 >= 50 THEN 'Average'
   ELSE 'Needs Help'
END AS PerformanceBand,
  COUNT(*) AS StudentCount
FROM StudentsPerformance
GROUP BY PerformanceBand
ORDER BY FIELD(PerformanceBand, 'Excellent', 'Good', 'Average', 'Needs Help');

-- Highest Avg Total With Lunch And Gender

SELECT 
  Gender,
  Lunch,
  ROUND(AVG(MathScore + ReadingScore + WritingScore), 2) AS AvgTotalScore
FROM StudentsPerformance
GROUP BY Gender, Lunch
ORDER BY AvgTotalScore DESC
LIMIT 3;

-- Most Consistent Parent Education Level

SELECT 
  ParentEducationLevel,
  ROUND(AVG((MathScore + ReadingScore + WritingScore)/3), 2) AS AvgScore,
  ROUND(STDDEV((MathScore + ReadingScore + WritingScore)/3), 2) AS StdDevScore
FROM StudentsPerformance
GROUP BY ParentEducationLevel
ORDER BY StdDevScore ASC
LIMIT 1;


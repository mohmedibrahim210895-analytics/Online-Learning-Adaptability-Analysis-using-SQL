Select * From dbo.[Students Adaptability Level - Sql Project]


Alter Table dbo.[Students Adaptability Level - Sql Project]
Add StudentID int Primary Key Identity (1, 1);


Select * From dbo.[Students Adaptability Level - Sql Project]

Create Table learningEnvironment
( 
	StudentID int Primary Key
);

Insert Into learning_environment (StudentID)
Select Top 500 ROW_NUMBER() OVER ( ORDER BY (Select NULL))
FROM sys.objects a
CROSS JOIN sys.objects b;

Select * From dbo.[Students Adaptability Level - Sql Project]



-- Q1- Displaying gender, age, education level, and internet type for all students.


Select Gender, Age, Education_Level, Internet_Type FROM dbo.[Students Adaptability Level - Sql Project];


-- Q2- Display all students who use Wifi and have Moderate adaptivity level.

Select Gender, Education_Level, Device
From [Students Adaptability Level - Sql Project]
WHERE internet_type = 'Wifi'
  AND adaptivity_level = 'Moderate'

-- Q3- Show all school students who use Mobile Data and have Low adaptivity level. 

Select gender, age, network_type 
From [Students Adaptability Level - Sql Project]
Where internet_type = 'Mobile Data'
  AND adaptivity_level = 'Low';

-- Q4- Display the number of students for each internet type and network type.

Select internet_type, network_type, Count(StudentID) As 'Students_Number'
From [Students Adaptability Level - Sql Project] 
GROUP BY internet_type, network_type;

-- Q5- Show education level, device, and number of students.

Select education_level, device, Count(StudentID) As 'Student_Number'
From [Students Adaptability Level - Sql Project]
Where financial_condition = 'Poor' OR financial_condition = 'Mid'
GROUP BY education_level, device;

-- Q6- Display education level and the average class duration for each education level (Chat GPT). 

Select education_level, 
AVG(
	Case
		WHEN CHARINDEX('-',class_duration) > 0
		THEN (CAST(LEFT(class_duration, CHARINDEX('-', class_duration)-1) AS FLOAT) +
			  CAST(RIGHT(class_duration, LEN(class_duration) - CHARINDEX('-',class_duration)) AS FLOAT)
			  ) / 2.0
		ELSE NULL
	END
) AS 'Average Of Class.D'
From [Students Adaptability Level - Sql Project]
GROUP BY education_level
HAVING AVG(
			Case
		WHEN CHARINDEX('-',class_duration) > 0
		THEN (CAST(LEFT(class_duration, CHARINDEX('-', class_duration)-1) AS FLOAT) +
			  CAST(RIGHT(class_duration, LEN(class_duration) - CHARINDEX('-',class_duration)) AS FLOAT)
			  ) / 2.0
		ELSE NULL
	END 
) > 1;

-- Q7- Display device and the count of students.

Select device, Count(StudentID) As Students_Number
FROM [Students Adaptability Level - Sql Project]
GROUP BY device
HAVING COUNT(*) > 1;

GO

-- Q8- Write a query using CASE to create a new column called Internet_Quality: 

Select 
gender, 
education_level, 
internet_type, 
network_type,
			 CASE
				When internet_type = 'Wifi'
			    AND network_type = '4G' 
				THEN 'Good'
				ELSE 'Limited'
			 END AS internet_quality
From [Students Adaptability Level - Sql Project];




-- Q9- Create a VIEW called connected_students that includes students.

Create View Connected_Students AS 

Select * FROM [Students Adaptability Level - Sql Project]
Where Location = 1
AND internet_type = 'Wifi'

Select * From Connected_Students
ORDER BY adaptivity_level;


-- Q10- For each education level, display: 

	Select education_level,
	Count(StudentID) AS Total_Students,
	SUM(
		Case
			When adaptivity_level = 'Low' 
			THEN 1
			ELSE 0
		END) AS Low_Students_Number,
	SUM(
        CASE
            WHEN adaptivity_level = 'Low' THEN 1
            ELSE 0
        END
    ) * 100.0 / COUNT(StudentID) AS Low_Ratio
	
	FROM [Students Adaptability Level - Sql Project]
	GROUP BY education_level
	HAVING 
			SUM(
				Case
					When adaptivity_level = 'Low' 
					THEN 1
				ELSE 0
			END) * 1.0 / Count(StudentID) > 0.3;



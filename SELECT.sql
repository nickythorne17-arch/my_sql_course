SELECT
    PatientId
  , AdmittedDate
  , DischargeDate
  , DATEADD (WEEK, -2, AdmittedDate) AS ReminderDate
  , DATEADD (MONTH, 3, DischargeDate) AS AppointmentDate
  , DATEDIFF (DAY, AdmittedDate, DischargeDate) AS LengthofStay
  , Hospital
  , Ward
FROM PATIENTSTAY
WHERE Hospital NOT IN ('Kingston', 'Pruh')
ORDER BY AdmittedDate, DischargeDate

--SELECT DATEADD (WEEK, -2, '2024-02-28') as Result

SELECT TOP 3
  Hospital
   ,Ward
     ,COUNT (*) as NumberOfPatient
       ,SUM (Tariff) AS TotalTariff
         ,AVG (Tariff) AS AverageTariff
         FROM PatientStay
         GROUP BY Hospital, Ward
         ORDER BY TotalTariff DESC



SELECT
   ps.AdmittedDate
   ,ps.PatientId
   ,ps.Hospital
FROM PatientStay ps

SELECT
    ps.PatientId
  , ps.AdmittedDate
  , H.Hospital
  , H.HospitalType
FROM PatientStay ps
FULL JOIN DimHospitalBad h
ON ps.Hospital = h.Hospital

SELECT
   ps.PatientId
   ,ps.Ethnicity
   , COALESCE (ps.Ethnicity, '-missing-') AS EthIsNull
FROM PatientStay ps
--WHERE ps.Ethnicity IS NULL

SELECT
   COUNT (*) AS 'Number of Patients (Total)'
  ,COUNT  (DISTINCT ps.Ethnicity) AS 'Number of Distint Ethnicities'
FROM PatientStay ps

SELECT DISTINCT Ethnicity
FROM PatientStay

--AND AdmittedDate Between '2024-02-26' AND '2024-02-28'
--AND AdmittedDate >= '2024-02-26'
  --AND Ward LIKE 'D%'
  --AND Ward IN ('Day Surgery', 'General Surgery')
  --OR Hospital = 'Pruh'
  --AND Ward = 'Dermatology'


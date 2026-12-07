use Hospital

-- Q01
Begin Tran 
	Update Patients
	Set WardId = 2
	where Id = 1
Commit tran

-- Q02
Begin Tran 
	Update Consultants
	set Salary = salary + 5000
	where Id = 1

Rollback

-- Q03
Begin tran
	Update Patients
	Set WardId = 3
	Where Id = 1

	Update Nurses
	Set ServesInWardId = 3
	Where Number = 1
Commit Tran

-- Q04
Begin tran
	Update Patients
	Set WardId = 2
	Where Id = 1
Save Tran PatientUpdate
	update Patients
	Set Name = 'Temporary Patient Name'
	where Id = 1
RollBack Tran PatientUpdate
Commit Tran

-- Q05
Begin Try
    Begin Tran
		Update Consultants
		SEt Salary = Salary + 3000
		Where Id = 1

    Commit Tran
End Try
Begin Catch
    If @@TRANCOUNT > 0
        RollBack Tran;

    Select
        ERROR_NUMBER()  As ErrorNumber,
        ERROR_MESSAGE() As ErrorMessage;
End Catch

-- Q06
Go
Create View vw_ConsultantPatientStatistics
As
Select c.Id, c.Name, c.Salary, COUNT(a.PatientId) AS PatientCount
From Consultants c
LEFT JOIN PatientConsultantAssignments a On c.Id = a.ConsultantId
Group By c.Id, c.Name, c.Salary

-- Q07
Select *
From vw_ConsultantPatientStatistics
Where PatientCount > 5

-- Q08
Go
Create Or Alter View dbo.vw_IndexedConsultantPatientCount
With SchemaBinding
As
	Select ConsultantId, COUNT_BIG(*) As Count
	From dbo.PatientConsultantAssignments PCA
	Group By ConsultantId


Create Unique Clustered Index IX_vw_IndexedConsultantPatientCount
On dbo.vw_IndexedConsultantPatientCount (ConsultantID);

-- Q09
Select ConsultantId, Count
From vw_IndexedConsultantPatientCount
Where Count > 5

-- Q10
Select name ,create_date, modify_date
From sys.views

-- Q11
Exec sp_helptext 'vw_PatientInformation'

-- Q12
Alter View vw_PatientInformation
As
Select Id, Name, DOB
From Patients

-- Q13
Drop View vw_ConsultantSalary;

-- Q14
Go
Create Or Alter View vw_PatientHospitalReport
As
	Select p.Id, p.Name As PatiantName, p.DOB, w.Name As WardName, C.Name As ConsultantName
	From Patients p
	Left Join Wards w On w.Id = p.WardId
	Left join PatientConsultantAssignments pca On pca.PatientId = p.Id
	Left Join Consultants c On c.Id = pca.ConsultantId

-- Q15
Select Id, PatiantName
From vw_PatientHospitalReport
Where ConsultansName Is Not Null

-- Q16
Select PatiantName, WardName, ConsultantName
From vw_PatientHospitalReport
Where WardName = 'Cardiology'

-- Q17
Select Top 1 With TIES *
From vw_ConsultantPatientStatistics
Order By PatientCount Desc

-- Q18
Select *
From vw_PatientAgeInformation
Where Age > 60

-- Q19
Select *
From vw_ConsultantPatientStatistics
Order By PatientCount Desc

-- Q20
Select WardName, COUNT_BIG(*) As PatientCount
From vw_PatientWardInformation
Group By WardName

-- Q21
Select s.name AS SchemaName,
       v.name AS ViewName,
       i.name AS IndexName,
       i.type_desc As IndexType
From sys.views v
join sys.schemas s On v.schema_id = s.schema_id
join sys.indexes i On v.object_id = i.object_id








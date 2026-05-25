create database woolt
go
use woolt
go

create table city
(id smallint identity(100,1) primary key not null,
nameCity varchar(15))
go

create table stores
(id smallint identity(100,1) primary key not null,
cityId smallint references city,
nameStore varchar(15))
go

create table delivers
(id smallint identity(100,1) primary key not null,
cityId smallint references city,
tz varchar(15) not null,
numberLicense varchar(10),
firstName varchar(15),
lastName varchar(15),
yearBorn date,
phone varchar(10),
sallary int,
[status] varchar(10),
bonus int
)
go

create table customers
(id  smallint identity(100,1) primary key not null,
cityId smallint references city,
firstName varchar(15),
lastName varchar(15),
dateOfBirth date,
points int,
phone varchar(10),
tz varchar(10)
)
go

create table orders
(id  smallint identity(100,1) primary key not null,
cityId smallint references city not null,
custId smallint references customers on delete Cascade not null,
delId smallint references delivers on delete Cascade not null,
storeId smallint references stores not null,
amount smallint,
[status] bit,
[date] date
)
go

--------------------------------------------------------
-- הכנסת נתונים פיקטיביים (מתוך קובץ script.sql המקורי) --
--------------------------------------------------------
SET IDENTITY_INSERT [dbo].[city] ON 
GO
INSERT [dbo].[city] ([id], [nameCity]) VALUES (100, N'ירושלים')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (101, N'בני ברק')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (102, N'חיפה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (103, N'קריות')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (104, N'צפת')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (105, N'אשדוד')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (106, N'בית שמש')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (107, N'ירוחם')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (108, N'דימונה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (109, N'נתניה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (110, N'אפולה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (111, N'ביתר')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (112, N'יבנה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (113, N'רחובות')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (114, N'ראשון לציון')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (115, N'פתח תקווה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (116, N'חדרה')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (117, N'באר שבע')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (118, N'אופקים')
INSERT [dbo].[city] ([id], [nameCity]) VALUES (119, N'טלזסטון')
GO
SET IDENTITY_INSERT [dbo].[city] OFF
GO

SET IDENTITY_INSERT [dbo].[customers] ON 
GO
INSERT [dbo].[customers] ([id], [cityId], [firstName], [lastName], [dateOfBirth], [points], [phone], [tz]) VALUES (104, 101, N'יהודית', N'פישר', CAST(N'1996-05-13' AS Date), 30, N'0527174581', NULL)
INSERT [dbo].[customers] ([id], [cityId], [firstName], [lastName], [dateOfBirth], [points], [phone], [tz]) VALUES (111, 104, N'משה', N'דיסקין', CAST(N'1955-05-27' AS Date), 175, N'0583295678', NULL)
GO
SET IDENTITY_INSERT [dbo].[customers] OFF
GO

SET IDENTITY_INSERT [dbo].[delivers] ON 
GO
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (100, 100, N'216370734', N'865437598', N'שמעון', N'מרגליות', CAST(N'1999-08-04' AS Date), N'0527175058', 118, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (101, 101, N'216538554', N'254986572', N'שלמה', N'יעקבי', CAST(N'2000-09-23' AS Date), N'0556798465', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (103, 102, N'329398200', N'958764521', N'יעקב', N'בנסון', CAST(N'2000-09-12' AS Date), N'0557841201', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (105, 103, N'216897536', N'125648552', N'משה', N'יצחקי', CAST(N'1998-10-13' AS Date), N'0533146558', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (106, 100, N'024586965', N'136528455', N'יהודה', N'בן שלמה', CAST(N'2001-07-13' AS Date), N'055679533', 114, N'בדרך', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (107, 105, N'028658102', N'656478521', N'אהרון', N'בוזאגלו', CAST(N'2003-09-30' AS Date), N'0583266385', 50, N'בחופשה', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (108, 106, N'032456998', N'658745892', N'יאיר', N'כהן', CAST(N'2006-03-16' AS Date), N'0556798564', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (109, 107, N'215698754', N'569865554', N'שלמה', N'לוי', CAST(N'2002-02-09' AS Date), N'0547170021', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (110, 108, N'264588532', N'256859755', N'יוסף', N'יצחקי', CAST(N'2007-03-25' AS Date), N'0556784652', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (112, 109, N'215635625', N'457896582', N'משה', N'זבולון', CAST(N'2024-03-05' AS Date), N'0556798565', 50, N'זמין', 0)
INSERT [dbo].[delivers] ([id], [cityId], [tz], [numberLicense], [firstName], [lastName], [yearBorn], [phone], [sallary], [status], [bonus]) VALUES (117, 110, N'215689588', N'425585556', N'אליהו', N'כהן', CAST(N'2007-03-02' AS Date), N'055679358', 50, N'זמין', 0)
GO
SET IDENTITY_INSERT [dbo].[delivers] OFF
GO

SET IDENTITY_INSERT [dbo].[orders] ON 
GO
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (106, 101, 104, 101, 100, 200, CAST(N'2025-02-24' AS Date), NULL)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (148, 104, 111, 106, 101, 200, CAST(N'2025-03-10' AS Date), NULL)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (149, 104, 111, 106, 101, 150, CAST(N'2025-03-10' AS Date), NULL)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (151, 104, 111, 106, 101, 200, CAST(N'2025-03-10' AS Date), NULL)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (152, 104, 111, 106, 101, 200, CAST(N'2025-03-10' AS Date), NULL)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (153, 104, 111, 106, 101, 100, CAST(N'2025-03-04' AS Date), 1)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (155, 104, 111, 106, 101, 200, CAST(N'2025-03-04' AS Date), 1)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (156, 104, 111, 106, 101, 150, CAST(N'2025-03-04' AS Date), 1)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (175, 104, 111, 106, 101, 150, CAST(N'2022-03-04' AS Date), 0)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (176, 104, 111, 106, 101, 150, CAST(N'2024-03-04' AS Date), 0)
INSERT [dbo].[orders] ([id], [cityId], [custId], [delId], [storeId], [amount], [date], [status]) VALUES (177, 104, 111, 106, 101, 150, CAST(N'2024-03-04' AS Date), 0)
GO
SET IDENTITY_INSERT [dbo].[orders] OFF
GO

SET IDENTITY_INSERT [dbo].[stores] ON 
GO
INSERT [dbo].[stores] ([id], [nameStore], [cityId]) VALUES (100, N'קצפת', 102)
INSERT [dbo].[stores] ([id], [nameStore], [cityId]) VALUES (101, N'קצפת', 104)
INSERT [dbo].[stores] ([id], [nameStore], [cityId]) VALUES (102, N'בייגל', 102)
INSERT [dbo].[stores] ([id], [nameStore], [cityId]) VALUES (103, N'BURGER', 102)
INSERT [dbo].[stores] ([id], [nameStore], [cityId]) VALUES (104, N'יעלה', 102)
GO
SET IDENTITY_INSERT [dbo].[stores] OFF
GO


-------------- טריגרים -------------

-- אם לקוח הזמין ביומהולדת שלו אז יש לו הנחה של 10 אחוז
create trigger birthDay on [dbo].[orders]
   after insert 
as 
begin
declare @custId smallint
select @custId= [custId] from inserted 
declare @dateOfBirthCust date
select @dateOfBirthCust=[dateOfBirth] from[dbo].[customers]
where id=@custId
update [dbo].[orders]
set [amount]=[amount]*0.9
where month([date])=month(@dateOfBirthCust)
and day([date])=day(@dateOfBirthCust)
end
go

-- כל קונה שמזמין נוסף לו בנקודות 10 אחוז מהקניה
create trigger points on [dbo].[orders]
   after insert
as 
begin
declare @custId smallint
select @custId= [custId] from inserted
declare @amountPoint smallint
select @amountPoint= [amount]*0.1 from inserted
update [dbo].[customers]
set [points]=[points]+@amountPoint
where id=@custId
end
go

-- בודק אם השליח מעל גיל 18
create trigger over18 on [dbo].[delivers]
   after insert 
as 
begin
declare @age date
select @age=[yearBorn] from inserted
if year(getdate())-year(@age)<18
begin
print 'error: age should be over 18'
rollback
end
end
go

-- בודק אם הכל באותו עיר
create trigger sameCity on [dbo].[orders]
   after insert 
as 
begin
declare @Id smallint

declare @cId smallint
select @Id=[custId] from inserted
select @cId=[cityId] from [dbo].[customers] where [id]=@Id

declare @dId smallint
select @Id=[delId] from inserted
select @dId=[cityId] from [dbo].[delivers] where [id]=@Id

declare @sId smallint
select @Id=[storeId] from inserted
select @sId=[cityId] from [dbo].[stores] where [id]=@Id

declare @city smallint 
select @city=[cityId] from inserted
if @city!=@sId or @city!=@cId or @city!=@dId
begin
print 'error: The city should be the same'
rollback
end
end
go

-- כשמזמינים אני רוצה את כל הפלאפונים של המשלוחנים שגרים בעיר הזאת
create trigger callingPhone on [dbo].[orders]
   after insert 
as 
begin
declare @delId smallint
select @delId = delId from inserted
select * from phone(@delId)
end
go

-- בעת הוספה של הזמנה אז הסטטוס של המשלוחן הופך להיות בדרך
create trigger onTheWay on [dbo].[orders]
   after insert 
as 
begin
declare @id smallint
select @id= id from inserted
declare @delId smallint
select @delId= [delId] from inserted
begin
update [dbo].[orders]
set [status]=0
where [id]=@id
update [dbo].[delivers]
set [status]='בדרך'
where [id]=@delId
end
end
go

-- ברגע שמעדכנים שהסטטוס של המשלוח 1 אז הסטטוס של המשלוחן הופך להיות זמין 
create trigger availeble on [dbo].[orders]
   after update 
as 
begin
declare @delId smallint
select @delId= [delId] from inserted
begin
update [dbo].[delivers]
set [status]='זמין'
where [id]=@delId
end
end
go

-- בודק אם השליח זמין 
create trigger delAvaileble on [dbo].[orders]
   after insert 
as 
begin
declare @delId smallint
select @delId= [delId] from inserted
if @delId not in(select id from phone_1)
begin
print 'error: the deliver need to be availeble'
rollback
end
end
go


------------ סמן (Cursor) ------------

declare @custId int
declare notBuy cursor
for select id from [dbo].[customers]
where id not in(select [custId] from [dbo].[orders]
where datediff(year,[date],getdate())<=2)
open notBuy
fetch next from notBuy into @custId
while @@fetch_status=0
begin
exec delcust @custId
fetch next from notBuy into @custid
end
close notBuy
deallocate notBuy
go


------------------ פונקציות -----------------

-- מביאה את כמות ההזמנות בחודש הזה לכל שליח
create function amountDel() returns table
as
return(select [delId], count(*) as amount from [dbo].[orders]
where month([date])=month(getdate())
and year([date])=year(getdate())
group by delid)
go

-- מביאה את כל הלקוחות שהם גם עובדים
create function worksAndBuys() returns table
as
return(select [tz] from [dbo].[delivers]
intersect 
select [tz] from customers)
go

-- פונקציה שמביאה לכל עיר את כל החנויות
create function storeInCity(@nameCity varchar(15)) returns varchar(200)
as
begin
declare @cityId smallint
select @cityId=[id] from [dbo].[city] 
where [nameCity]=@nameCity
declare @stores varchar(200)
select @stores=STRING_AGG([nameStore],', ') 
from [dbo].[stores]
where [dbo].[stores].cityId= @cityId   
return @stores
end
go

-- פונקציה המגרילה לקוח
create function randCust(@rand float, @id smallint) returns varchar(15)
as
begin
declare @nameCust varchar(15)
select @nameCust = firstName from [dbo].[customers]
where [id] = (floor(@rand * (@id - 100 + 1)) + 100) 
if @nameCust is null
    set @nameCust = 'לקוח לא נמצא'
return @nameCust
end
go

-- view לקבלת עיר שם עובד ומספר טלפון של העובד מתי שהם זמינים
create view phone_1
as
select [dbo].[delivers].[id], [nameCity], ([firstName]+' '+[lastName]) fullName, [phone] 
from [dbo].[delivers] join [dbo].[city] 
on [dbo].[city].id=[dbo].[delivers].cityId
where [dbo].[delivers].[status] = 'זמין'
go

-- מביאה את כל מספרי הטלפון והשמות של השליחים של העיר שנתונה לה
create function phone(@city varchar(15)) returns table
as
return(select * from phone_1
where [nameCity]=@city)
go

-- מביא את כל המשלוחנים שאין להם משלוח
create function notOrder() returns table
as
return(select [firstName] from [dbo].[delivers]
left join [dbo].[orders]
on [dbo].[orders].delId=[dbo].[delivers].id
where [dbo].[orders].delId is null)
go

-- לכל לקוח את ההזמנה/הזמנות הכי יקרה
create function custBuyAlot() returns table
as
return(select distinct [dbo].[orders].[custId], [amount] from [dbo].[orders] join
(select custId, max(amount) as maxAmount
from [dbo].[orders]
group by custId) q1
on [dbo].[orders].custId=q1.custId
and [orders].amount = q1.maxAmount)
go


-------------------- פרוצדורות --------------------

-- כל שליח שיש לו יותר מכמות הזמנות בחודש זה יתווסף לו כסף למשכורת
create procedure worksWell (@add int, @amount smallint) as 
begin
update [dbo].[delivers]  
set [sallary]=[sallary]+@add
where [id] in 
(select delId from dbo.amountDel() where amount > @amount)
end
go

-- שני שליחים שיש להם את כמות ההזמנות הגבוהה ביותר יתווסף להם סכום לבונוס
create procedure twoWorksWell (@add int) as 
begin
with addBonus as
(select delId, count(*) as amount, row_number() over (order by count(*) desc) as rn
from [dbo].[orders]
where month([date])=month(getdate())
and year([date])=year(getdate())
group by delid)
update [dbo].[delivers]  
set [bonus]=[bonus]+@add
where [id] in(
select delId from addBonus
where rn < 3)
end
go

-- מקבלת קוד קונה ומוחקת אותו
create procedure delcust(@custId smallint) as 
begin
delete [dbo].[customers] 
where [id]=@custId
end
go

-- מאפסת כל חודש את הבונוס
create procedure dalateBonus as 
begin
update [dbo].[delivers]
set [bonus]=0
end
go
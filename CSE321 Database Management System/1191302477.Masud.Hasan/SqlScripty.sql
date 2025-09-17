USE [student22]
GO

/****** Object:  Table [dbo].[AssignmentMarks]    Script Date: 4/4/2022 11:30:03 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[AssignmentMarks](
	[Id] [nchar](10) NOT NULL,
	[Quiz] [nchar](10) NULL,
	[MainExam] [nvarchar](50) NULL,
	[Assignment] [int] NULL,
	[Test] [int] NULL,
	[StudentId] [int] NOT NULL,
	[CourseId] [int] NOT NULL
) ON [PRIMARY]

GO

ALTER TABLE [dbo].[AssignmentMarks]  WITH CHECK ADD  CONSTRAINT [FK_AssignmentMarks_Course] FOREIGN KEY([CourseId])
REFERENCES [dbo].[Course] ([CourseId])
GO

ALTER TABLE [dbo].[AssignmentMarks] CHECK CONSTRAINT [FK_AssignmentMarks_Course]
GO

ALTER TABLE [dbo].[AssignmentMarks]  WITH CHECK ADD  CONSTRAINT [FK_AssignmentMarks_student] FOREIGN KEY([StudentId])
REFERENCES [dbo].[student] ([StudentId])
GO

ALTER TABLE [dbo].[AssignmentMarks] CHECK CONSTRAINT [FK_AssignmentMarks_student]
GO

/******creating course table *****/
USE [student22]
GO

/****** Object:  Table [dbo].[Course]    Script Date: 4/4/2022 11:32:22 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Course](
	[CourseId] [int] IDENTITY(1,1) NOT NULL,
	[CourseName] [nvarchar](50) NULL,
	[CreditHours] [int] NULL,
 CONSTRAINT [PK_Course] PRIMARY KEY CLUSTERED 
(
	[CourseId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/******creating Lecture table *****/
USE [student22]
GO

/****** Object:  Table [dbo].[Lecture]    Script Date: 4/4/2022 11:32:41 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Lecture](
	[LectureID] [int] NOT NULL,
	[AcademicPost] [nvarchar](max) NULL,
	[Major] [nchar](10) NULL,
	[HighestQualification] [nvarchar](50) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO

/******creating Student table *****/

USE [student22]
GO

/****** Object:  Table [dbo].[student]    Script Date: 4/4/2022 11:32:52 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

SET ANSI_PADDING ON
GO

CREATE TABLE [dbo].[student](
	[StudentId] [int] IDENTITY(1,1) NOT NULL,
	[State of origin] [nvarchar](50) NULL,
	[High School] [nvarchar](50) NULL,
	[UEC Result] [nchar](10) NULL,
	[age] [int] NULL,
	[gender] [char](10) NULL,
 CONSTRAINT [PK_student] PRIMARY KEY CLUSTERED 
(
	[StudentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

SET ANSI_PADDING OFF
GO



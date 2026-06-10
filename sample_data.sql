-- =============================
-- INSERT LARGE DATA FOR 12 TABLES
-- =============================

INSERT INTO customer VALUES
(1,'Apex Solutions','Boston','contact@apex.com','TX1001','6175551001'),
(2,'Bright Tech','New York','info@brighttech.com','TX1002','2125551002'),
(3,'CloudNova','Seattle','support@cloudnova.com','TX1003','2065551003'),
(4,'DataBridge Inc','Chicago','hello@databridge.com','TX1004','3125551004'),
(5,'EverPeak Corp','San Francisco','sales@everpeak.com','TX1005','4155551005'),
(6,'SkyNet Analytics','Austin','contact@skynet.com','TX1006','5125551006'),
(7,'Nova Systems','Miami','support@nova.com','TX1007','3055551007'),
(8,'Quantum Data','Dallas','sales@quantum.com','TX1008','2145551008');

INSERT INTO aws_account VALUES
(101,'Apex-Prod',1),
(102,'Apex-Dev',1),
(103,'Bright-Main',2),
(104,'Bright-Test',2),
(105,'CloudNova-Prod',3),
(106,'CloudNova-Backup',3),
(107,'DataBridge-Analytics',4),
(108,'EverPeak-Core',5),
(109,'SkyNet-Core',6),
(110,'SkyNet-Backup',6),
(111,'Nova-Prod',7),
(112,'Quantum-Core',8);

INSERT INTO aws_service VALUES
(201,'Amazon EC2','EC2','Compute',120.00),
(202,'Amazon S3','S3','Storage',40.00),
(203,'Amazon RDS','RDS','Database',95.00),
(204,'Amazon VPC','VPC','Networking',60.00),
(205,'AWS Shield','SHIELD','Security',75.00),
(206,'Amazon CloudWatch','CLOUDWATCH','Monitoring',35.00),
(207,'AWS Lambda','LAMBDA','Compute',55.00),
(208,'Amazon DynamoDB','DYNAMODB','Database',85.00),
(209,'Amazon Redshift','REDSHIFT','Analytics',110.00),
(210,'Amazon EKS','EKS','Compute',100.00);

INSERT INTO region VALUES
(1001,'us-east-1','USA'),
(1002,'us-west-2','USA'),
(1003,'eu-west-1','Ireland'),
(1004,'ap-southeast-1','Singapore'),
(1005,'ap-northeast-1','Japan'),
(1006,'eu-central-1','Germany');

INSERT INTO account_region VALUES
(101,1001),(102,1001),(103,1002),(104,1002),
(105,1003),(106,1003),(107,1004),(108,1005),
(109,1001),(110,1002),(111,1004),(112,1006);

INSERT INTO employee VALUES
(701,'Emma Johnson','Cloud Sales','emma@awsdemo.com'),
(702,'Michael Chen','Support','michael@awsdemo.com'),
(703,'Sophia Lee','Solutions Architecture','sophia@awsdemo.com'),
(704,'Daniel Kim','Cloud Sales','daniel@awsdemo.com'),
(705,'Olivia Wang','Finance','olivia@awsdemo.com'),
(706,'Jason Lin','Analytics','jason@awsdemo.com');

INSERT INTO account_manager_assignment VALUES
(801,1,701,'2026-01-01'),
(802,2,704,'2026-01-01'),
(803,3,703,'2026-01-01'),
(804,4,704,'2026-01-01'),
(805,5,701,'2026-01-01'),
(806,6,706,'2026-01-01'),
(807,7,703,'2026-01-01'),
(808,8,705,'2026-01-01');

INSERT INTO support_ticket VALUES
(601,1,'EC2 outage','High','2026-01-10','Open'),
(602,2,'S3 access issue','Medium','2026-01-11','Closed'),
(603,3,'RDS latency','High','2026-01-12','In Progress'),
(604,4,'Lambda timeout','Low','2026-01-13','Closed'),
(605,5,'Billing issue','Medium','2026-01-14','Open'),
(606,6,'EKS deployment issue','High','2026-01-15','Open'),
(607,7,'Database timeout','High','2026-01-16','Closed'),
(608,8,'Security alert','High','2026-01-17','In Progress');

INSERT INTO purchase VALUES
(301,'2026-01-05',115,1,201),
(302,'2026-01-06',38,1,202),
(303,'2026-01-08',92,1,203),
(304,'2026-01-12',55,1,207),
(305,'2026-01-18',74,1,205),
(306,'2026-01-25',39,1,202),
(307,'2026-01-07',90,2,203),
(308,'2026-01-10',58,2,204),
(309,'2026-01-20',35,2,206),
(310,'2026-01-06',118,3,201),
(311,'2026-01-09',40,3,202),
(312,'2026-01-15',85,3,208),
(313,'2026-01-22',75,3,205),
(314,'2026-01-28',56,3,207),
(315,'2026-01-11',53,4,207),
(316,'2026-01-14',82,4,208),
(317,'2026-01-17',37,4,202),
(318,'2026-01-27',91,4,203),
(319,'2026-01-05',120,5,201),
(320,'2026-01-06',39,5,202),
(321,'2026-01-09',94,5,203),
(322,'2026-01-13',60,5,204),
(323,'2026-01-19',76,5,205),
(324,'2026-01-23',35,5,206),
(325,'2026-01-30',57,5,207),
(326,'2026-01-15',110,6,209),
(327,'2026-01-16',100,6,210),
(328,'2026-01-17',120,7,201),
(329,'2026-01-18',40,7,202),
(330,'2026-01-19',95,8,203),
(331,'2026-01-20',110,8,209);

INSERT INTO invoice VALUES
(401,301,'2026-01-06',115,'Paid'),
(402,302,'2026-01-07',38,'Paid'),
(403,303,'2026-01-09',92,'Pending'),
(404,304,'2026-01-13',55,'Paid'),
(405,305,'2026-01-19',74,'Overdue'),
(406,306,'2026-01-26',39,'Paid'),
(407,307,'2026-01-08',90,'Paid'),
(408,308,'2026-01-11',58,'Pending'),
(409,309,'2026-01-21',35,'Paid'),
(410,310,'2026-01-07',118,'Paid'),
(411,311,'2026-01-10',40,'Paid'),
(412,312,'2026-01-16',85,'Pending');

INSERT INTO payment VALUES
(501,401,'2026-01-06','Credit Card',115),
(502,402,'2026-01-07','Wire Transfer',38),
(503,404,'2026-01-13','ACH',55),
(504,406,'2026-01-26','Credit Card',39),
(505,407,'2026-01-08','Wire Transfer',90),
(506,409,'2026-01-21','ACH',35),
(507,410,'2026-01-07','Credit Card',118);

INSERT INTO usage_log VALUES
(901,101,201,'2026-01-05',120,115),
(902,102,202,'2026-01-06',320,38),
(903,103,203,'2026-01-07',95,90),
(904,104,204,'2026-01-10',50,58),
(905,105,201,'2026-01-06',125,118),
(906,106,208,'2026-01-15',80,85),
(907,107,207,'2026-01-11',78,53),
(908,108,203,'2026-01-27',92,91),
(909,109,209,'2026-01-15',110,110),
(910,110,210,'2026-01-16',100,100),
(911,111,201,'2026-01-17',130,120),
(912,112,203,'2026-01-18',90,95);
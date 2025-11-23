/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE TABLE `booking` (
  `booking_id` int NOT NULL,
  `cust_id` int DEFAULT NULL,
  `booking_type` enum('tour','transport','hotel') NOT NULL,
  `booking_total_price` int DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `cust_id` (`cust_id`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`cust_id`) REFERENCES `customer` (`cust_id`),
  CONSTRAINT `booking_total_price_gt_zero` CHECK ((`booking_total_price` > 0))
) ;
INSERT INTO `booking` VALUES (1,50,'transport',65018,'2023-11-21'),(2,51,'transport',56441,'2023-07-02'),(3,2,'transport',123842,'2023-07-04'),(4,33,'transport',189538,'2023-10-25'),(5,86,'transport',118280,'2023-11-21'),(6,53,'transport',187592,'2023-06-17'),(7,86,'transport',85915,'2024-03-12'),(8,12,'transport',168915,'2023-08-13'),(9,60,'transport',71875,'2023-11-23'),(10,53,'transport',185449,'2023-12-09'),(11,80,'transport',101759,'2023-10-28'),(12,97,'transport',169609,'2023-11-17'),(13,16,'transport',38137,'2024-03-03'),(14,7,'transport',112073,'2023-11-08'),(15,87,'transport',128470,'2024-04-03'),(16,85,'transport',194495,'2023-08-14'),(17,79,'transport',41145,'2023-08-26'),(18,1,'transport',50568,'2023-12-03'),(19,71,'transport',165594,'2023-11-04'),(20,90,'transport',44510,'2023-09-20'),(21,24,'transport',51238,'2024-01-13'),(22,99,'transport',72818,'2023-07-26'),(23,89,'transport',95190,'2024-04-01'),(24,56,'transport',39010,'2023-07-07'),(25,79,'transport',112009,'2023-09-12'),(26,87,'transport',61672,'2023-08-30'),(27,79,'transport',115006,'2024-01-09'),(28,31,'transport',21313,'2023-06-13'),(29,61,'transport',171411,'2024-04-19'),(30,10,'transport',94236,'2024-03-05'),(31,91,'transport',180213,'2024-01-24'),(32,62,'transport',38370,'2023-07-03'),(33,43,'transport',194922,'2023-09-10'),(34,30,'hotel',50023,'2023-09-10'),(35,84,'hotel',181752,'2023-11-12'),(36,68,'hotel',37994,'2023-11-15'),(37,40,'hotel',158179,'2024-06-09'),(38,96,'hotel',54611,'2023-12-31'),(39,75,'hotel',125481,'2023-12-14'),(40,62,'hotel',52503,'2024-04-23'),(41,51,'hotel',169649,'2023-06-29'),(42,23,'hotel',171364,'2024-04-16'),(43,29,'hotel',87215,'2023-11-07'),(44,93,'hotel',39506,'2023-12-28'),(45,80,'hotel',108814,'2024-02-03'),(46,66,'hotel',197784,'2024-01-03'),(47,79,'hotel',53282,'2024-03-22'),(48,45,'hotel',47964,'2023-09-21'),(49,65,'hotel',115591,'2024-02-25'),(50,20,'hotel',71296,'2024-01-13'),(51,28,'hotel',43051,'2024-04-17'),(52,100,'hotel',83024,'2023-12-24'),(53,8,'hotel',170012,'2023-06-15'),(54,7,'hotel',33508,'2023-10-13'),(55,69,'hotel',25028,'2023-08-22'),(56,44,'hotel',40334,'2024-03-10'),(57,72,'hotel',73683,'2023-08-18'),(58,62,'hotel',140390,'2024-04-15'),(59,36,'hotel',142712,'2024-04-04'),(60,23,'hotel',161056,'2024-02-11'),(61,92,'hotel',156557,'2024-01-28'),(62,90,'hotel',46481,'2023-08-27'),(63,89,'hotel',126432,'2024-03-03'),(64,48,'hotel',107566,'2024-04-02'),(65,12,'hotel',36710,'2024-05-15'),(66,94,'hotel',144275,'2023-11-16'),(67,99,'tour',117299,'2024-03-03'),(68,13,'tour',63788,'2024-03-31'),(69,7,'tour',145605,'2024-02-11'),(70,88,'tour',137898,'2023-11-19'),(71,58,'tour',32052,'2023-06-29'),(72,33,'tour',55362,'2023-07-18'),(73,63,'tour',110293,'2024-05-19'),(74,57,'tour',39233,'2023-06-28'),(75,74,'tour',37514,'2023-06-30'),(76,69,'tour',152492,'2023-07-14'),(77,14,'tour',45342,'2024-05-04'),(78,39,'tour',111206,'2023-10-11'),(79,86,'tour',25560,'2023-10-03'),(80,73,'tour',79067,'2023-08-11'),(81,74,'tour',33874,'2024-01-30'),(82,50,'tour',183927,'2023-09-22'),(83,12,'tour',54026,'2024-05-31'),(84,5,'tour',163152,'2023-09-30'),(85,58,'tour',194826,'2023-07-31'),(86,54,'tour',181534,'2023-07-04'),(87,77,'tour',151324,'2023-07-27'),(88,10,'tour',83204,'2023-07-03'),(89,24,'tour',139491,'2023-12-19'),(90,32,'tour',179658,'2024-03-17'),(91,26,'tour',159825,'2024-04-11'),(92,10,'tour',136042,'2023-06-26'),(93,46,'tour',41015,'2024-05-15'),(94,75,'tour',108252,'2023-08-24'),(95,86,'tour',106572,'2023-08-21'),(96,96,'tour',49347,'2024-02-04'),(97,38,'tour',78085,'2023-11-02'),(98,92,'tour',195001,'2024-04-05'),(99,10,'tour',79408,'2023-10-15'),(100,34,'tour',141852,'2024-01-31');

CREATE TABLE `customer` (
  `cust_id` int NOT NULL AUTO_INCREMENT,
  `cust_email` varchar(50) DEFAULT NULL,
  `cust_first_name` varchar(15) DEFAULT NULL,
  `cust_last_name` varchar(15) DEFAULT NULL,
  `cust_address` varchar(50) DEFAULT NULL,
  `cust_phone` bigint unsigned DEFAULT NULL,
  `cust_cnic` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`cust_id`),
  UNIQUE KEY `cust_phone_unq` (`cust_phone`),
  UNIQUE KEY `cust_cnic_unq` (`cust_cnic`),
  CONSTRAINT `cust_cnic_length` CHECK ((length(`cust_cnic`) = 13)),
  CONSTRAINT `cust_first_name_nn` CHECK ((`cust_first_name` is not null)),
  CONSTRAINT `cust_last_name_nn` CHECK ((`cust_last_name` is not null)),
  CONSTRAINT `cust_phone_length` CHECK ((length(`cust_phone`) = 11))
) ;
INSERT INTO `customer` VALUES (1,'bholton0@time.com','Blondie','Holton','8 Ruskin Way',15070245896,7032623041426),(2,'hclimo1@reddit.com','Henrik','Climo','8 Coleman Hill',21993089555,5221082142379),(3,'ewhelpton2@house.gov','Emmerich','Whelpton','5018 Red Cloud Drive',81224351638,2462353419751),(4,'snuttall3@mit.edu','Sonia','Nuttall','12074 Magdeline Terrace',14003780063,2073545144160),(5,'gzuann4@flickr.com','Gwendolin','Zuann','0267 Prairieview Center',87667787795,8780171566732),(6,'igumn5@unblog.fr','Ingeborg','Gumn','465 Sommers Pass',21903227055,8703208550362),(7,'lchiddy6@japanpost.jp','Lorain','Chiddy','06 Melrose Plaza',24003489950,7889121237231),(8,'rstickland7@java.com','Rene','Stickland','78664 Harper Place',31449369031,9723077700396),(9,'ucapey8@ning.com','Ulrikaumeko','Capey','13 Northland Way',33890270700,1169005639919),(10,'lfishwick9@bigcartel.com','Lorie','Fishwick','3 5th Pass',22878904280,8138684142959),(11,'cdufera@smh.com.au','Culver','Dufer','768 Golden Leaf Alley',49136203029,9685724650268),(12,'fschutzeb@imdb.com','Fons','Schutze','0131 Eagle Crest Parkway',50353851498,8358101044257),(13,'rratkec@washington.edu','Roberto','Ratke','48212 Towne Alley',38956995270,8091451970024),(14,'obellinod@twitpic.com','Orton','Bellino','4947 Saint Paul Court',59976258654,4265987573820),(15,'cappletone@prweb.com','Carmela','Appleton','4725 Dorton Pass',21984949435,4633206412524),(16,'rsummerleyf@diigo.com','Renie','Summerley','051 Dahle Pass',27256845379,4639683640975),(17,'kshinfieldg@weather.com','Kelila','Shinfield','138 Warbler Crossing',49300160334,5209232750851),(18,'tsteventonh@google.co.uk','Tudor','Steventon','0 Waubesa Hill',83782502466,7038938982516),(19,'atrouncei@goo.ne.jp','Alfy','Trounce','0 Green Ridge Park',22439225732,4274527178709),(20,'lollettj@bloglines.com','Lotty','Ollett','68160 Texas Park',11926384117,9632858519605),(21,'wplayerk@elpais.com','Wally','Player','03554 Dunning Avenue',29943053215,9884259896561),(22,'jbolderoel@livejournal.com','Jasun','Bolderoe','2062 Spohn Street',98718299891,7257832326184),(23,'akiltiem@yahoo.co.jp','Antonetta','Kiltie','144 Grasskamp Alley',18949842968,6754443759001),(24,'dhaggathn@noaa.gov','Daniella','Haggath','9 Pepper Wood Center',85667797676,6659826603560),(25,'vpilmero@marketwatch.com','Vivian','Pilmer','88847 Raven Circle',31497704312,8831756588377),(26,'bdumperp@drupal.org','Brita','Dumper','5633 Sheridan Way',40526640475,5538742047239),(27,'vwindmillq@marketwatch.com','Vito','Windmill','699 Darwin Junction',43081083006,8492837557613),(28,'bellerayr@wunderground.com','Buck','Elleray','31 Ludington Center',34495088145,6769096248378),(29,'bsuthernss@ca.gov','Bellanca','Sutherns','7793 Helena Plaza',46491723308,8000609292611),(30,'dpeaset@paginegialle.it','Duke','Pease','80 Sheridan Pass',83136287457,3123716483141),(31,'rdanaheru@usatoday.com','Rivy','Danaher','67610 Moulton Parkway',49808113759,1918903277695),(32,'kivimeyv@mtv.com','Kylie','Ivimey','20 Moland Pass',68872313195,3409829595138),(33,'fspeakew@xrea.com','Fritz','Speake','028 Ohio Plaza',91443880233,4756871383791),(34,'tjanuaryx@facebook.com','Torrance','January','9 Spaight Center',47122711141,8663586623852),(35,'alokiery@mashable.com','Artemas','Lokier','199 Arapahoe Drive',13981274089,1819141406477),(36,'teglaisez@smh.com.au','Tana','Eglaise','793 Prentice Trail',59478053112,1857645199395),(37,'ebodega10@shareasale.com','Emelina','Bodega','342 Warbler Place',40677796843,6968096661645),(38,'lfice11@columbia.edu','Laina','Fice','9 Almo Hill',53731073192,7199943623139),(39,'rfursey12@slashdot.org','Rorke','Fursey','2602 Del Mar Street',45108071578,6454167876774),(40,'dassiter13@indiatimes.com','Dick','Assiter','77595 Lakewood Gardens Parkway',75795522665,4175991670912),(41,'jcongrave14@w3.org','Junie','Congrave','18 High Crossing Place',11560692852,6265412059812),(42,'mdomegan15@aboutads.info','Mead','Domegan','70823 Coleman Pass',87369646932,3993278733900),(43,'jpriter16@un.org','Jay','Priter','85702 Mitchell Point',65493961685,9837559652411),(44,'gpallatina17@adobe.com','Gardiner','Pallatina','21 Ludington Court',74744183602,9336237880266),(45,'ascad18@desdev.cn','Abagail','Scad','8 8th Drive',63371681187,5874262890393),(46,'kmccomish19@house.gov','Kira','McComish','5 Hanover Street',11446538685,7946692896457),(47,'bshellard1a@sogou.com','Bertram','Shellard','8 Corry Court',28736369709,6425037045861),(48,'gtrott1b@statcounter.com','Gabrila','Trott','13909 Truax Drive',68035902145,3885163202932),(49,'llecointe1c@nasa.gov','Laney','Lecointe','56 Sutherland Terrace',76353911887,2080167857940),(50,'nfetherston1d@patch.com','Nicoli','Fetherston','28 Hintze Circle',67138995774,7117410736799),(51,'lgardener1e@google.pl','Laurene','Gardener','21429 Reindahl Parkway',18790454289,5794304480548),(52,'nsimons1f@guardian.co.uk','Nanci','Simons','95487 Everett Court',30496160203,1702198420004),(53,'ggoodliffe1g@examiner.com','Gordy','Goodliffe','46 Lawn Junction',18046916262,1990153631502),(54,'atattoo1h@prweb.com','Allyn','Tattoo','27423 Sheridan Circle',59306211957,9848776836233),(55,'achown1i@huffingtonpost.com','Alvina','Chown','72 Becker Hill',38486092101,7639570054133),(56,'ecosser1j@nydailynews.com','Elna','Cosser','8 Rockefeller Street',81633033695,6037894849415),(57,'mcurrell1k@xing.com','Melita','Currell','6 Elka Center',18434289868,8670386966371),(58,'abarge1l@china.com.cn','Augy','Barge','80 Merchant Court',89351041064,5460437981010),(59,'cfranceschino1m@alibaba.com','Concettina','Franceschino','4430 New Castle Parkway',66796180665,7496651009694),(60,'gspragg1n@usatoday.com','Gerek','Spragg','4687 Thompson Avenue',38282215042,4032486775078),(61,'cturbill1o@amazon.co.jp','Cassy','Turbill','0 Loftsgordon Lane',38598945051,4117386699698),(62,'deykelhof1p@example.com','Deirdre','Eykelhof','97 Grayhawk Road',10402055517,6493180101526),(63,'deslie1q@surveymonkey.com','Dehlia','Eslie','26 Elka Plaza',92761354211,2291606000153),(64,'csambells1r@ted.com','Craggie','Sambells','76897 Carey Hill',76668675604,2269110794078),(65,'pbligh1s@washington.edu','Pepi','Bligh','21 Randy Junction',13629413695,5745831888544),(66,'alygoe1t@last.fm','Arturo','Lygoe','97 Swallow Court',25109481237,1852752175017),(67,'pdagworthy1u@princeton.edu','Perrine','Dagworthy','73 Upham Trail',23206271462,8701631044744),(68,'rbrinkman1v@facebook.com','Rancell','Brinkman','6709 Rieder Drive',88316365456,1580616560683),(69,'pmollett1w@businessinsider.com','Penelope','Mollett','59707 American Drive',21718826503,7573629732874),(70,'kfever1x@indiegogo.com','Katha','Fever','591 Walton Street',73082098499,3776276444813),(71,'hrookwell1y@sfgate.com','Henka','Rookwell','404 Susan Junction',79991757554,7995061884765),(72,'hrubin1z@amazon.co.jp','Heywood','Rubin','54664 International Court',20323448898,5901185568222),(73,'mmcfetrich20@free.fr','Meggy','McFetrich','87 Surrey Parkway',40915416538,5476320740571),(74,'phazelby21@foxnews.com','Pippa','Hazelby','523 Mccormick Way',33344512012,2232802321035),(75,'santao22@51.la','Sena','Antao','3 Dunning Road',35747367377,2921927927000),(76,'plemmens23@ovh.net','Peggie','Lemmens','70 Clarendon Court',24099892554,9633309214347),(77,'hgarman24@google.pl','Hersch','Garman','95 Pawling Park',46559810564,4099940909379),(78,'hcrees25@baidu.com','Hayley','Crees','4541 Spaight Road',58628443099,6094934763241),(79,'lsouthcoat26@berkeley.edu','Lacey','Southcoat','975 Cardinal Crossing',74066775508,5403371080311),(80,'bseally27@globo.com','Boothe','Seally','2032 Mccormick Center',83710738618,7320711901984),(81,'ajeggo28@microsoft.com','Allison','Jeggo','0917 Knutson Circle',91270002668,8935261815621),(82,'amckern29@i2i.jp','Alysia','McKern','3 Waxwing Court',26959409048,8893021843113),(83,'rkeets2a@sourceforge.net','Reagan','Keets','63315 Iowa Center',48732423740,4727601712686),(84,'mbrimmicombe2b@narod.ru','Melisande','Brimmicombe','880 Sunbrook Drive',73817242605,1231495758203),(85,'gpaddle2c@buzzfeed.com','Gunar','Paddle','757 Cardinal Place',41730943713,7242114301130),(86,'kmcconnel2d@meetup.com','Karim','McConnel','3503 Lotheville Pass',16962247921,6904836125955),(87,'jradsdale2e@pbs.org','Justis','Radsdale','9 Independence Pass',51415354323,8951943528960),(88,'eposselt2f@walmart.com','Elfrieda','Posselt','968 Chinook Crossing',63115441980,3809514126360),(89,'lkilfeder2g@omniture.com','Leanor','Kilfeder','07 Bunker Hill Junction',46276173259,4877365040045),(90,'qhandy2h@pcworld.com','Quincy','Handy','1904 Hollow Ridge Point',78601559604,4415794218115),(91,'ebauckham2i@unc.edu','Edgard','Bauckham','43 Mayer Park',37488513243,6338868721001),(92,'apeebles2j@tinyurl.com','Aindrea','Peebles','390 Shopko Pass',99465790290,6210253567187),(93,'gfalk2k@time.com','Giraldo','Falk','55025 Melvin Plaza',49132844859,4161043083635),(94,'mlaxe2l@bbc.co.uk','Maitilde','Laxe','0455 Basil Crossing',34318984879,9631409415636),(95,'bokerin2m@apple.com','Brana','O\'Kerin','8585 Bultman Crossing',62592614893,1229454239557),(96,'sleggan2n@flavors.me','Sanson','Leggan','8 Eagle Crest Center',73470907717,4021706310825),(97,'dlabbe2o@dailymail.co.uk','Dulcie','Labbe','66169 Muir Court',74118920267,7372638874813),(98,'sphilip2p@moonfruit.com','Sayre','Philip','0634 Petterle Avenue',90927838147,8334207156737),(99,'gpalmby2q@noaa.gov','George','Palmby','4057 Buell Parkway',53147692816,4854371909124),(100,'fburthom2r@hibu.com','Feliza','Burthom','34 Monument Alley',71510018472,3212324630677);

CREATE TABLE `facility` (
  `tour_id` int DEFAULT NULL,
  `fac_id` int NOT NULL AUTO_INCREMENT,
  `fac_type` enum('Dinner','Lunch','Break Fast','Guide') DEFAULT NULL,
  `fac_name` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`fac_id`),
  KEY `fac_tour_id_fk` (`tour_id`),
  CONSTRAINT `fac_tour_id_fk` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`tour_id`),
  CONSTRAINT `fac_name_nn` CHECK ((`fac_name` is not null)),
  CONSTRAINT `fac_type_nn` CHECK ((`fac_type` is not null)),
  CONSTRAINT `tour_id_nn` CHECK ((`tour_id` is not null))
);
INSERT INTO `facility` VALUES (7,1,'Dinner','Pitherick'),(12,2,'Dinner','Bernon'),(6,3,'Guide','Menichelli'),(8,4,'Guide','Patriche'),(9,5,'Break Fast','Hartil'),(13,6,'Guide','L\'Hommee'),(6,7,'Lunch','Dennison'),(6,8,'Lunch','Gregh'),(20,9,'Guide','Dilkes'),(17,10,'Break Fast','Denidge'),(8,11,'Break Fast','Olivelli'),(19,12,'Break Fast','Santello'),(2,13,'Lunch','Garie'),(14,14,'Dinner','Impey'),(7,15,'Guide','Abbison'),(7,16,'Lunch','Gritten'),(6,17,'Guide','Strauss'),(5,18,'Guide','Attenborough'),(7,19,'Break Fast','Yeskin'),(5,20,'Dinner','Myring'),(1,21,'Dinner','Forsey'),(8,22,'Guide','Stouther'),(6,23,'Dinner','Luxton'),(17,24,'Dinner','Trewhela'),(20,25,'Guide','Dosdell'),(13,26,'Guide','Loads'),(15,27,'Break Fast','McKinless'),(6,28,'Guide','Baggett'),(10,29,'Guide','Taylor'),(9,30,'Dinner','Garton'),(1,31,'Guide','Reynalds'),(13,32,'Lunch','D\'Antonio'),(16,33,'Break Fast','Slott'),(10,34,'Guide','Wolton'),(4,35,'Lunch','Shervington'),(3,36,'Guide','Wollaston'),(19,37,'Dinner','Blunkett'),(15,38,'Break Fast','Spoerl'),(15,39,'Break Fast','Plampeyn'),(20,40,'Dinner','Cuzen'),(13,41,'Lunch','Whistan'),(2,42,'Dinner','Joly'),(18,43,'Dinner','Muddiman'),(16,44,'Break Fast','Sneath'),(10,45,'Dinner','Heditch'),(8,46,'Dinner','Denmead'),(15,47,'Lunch','Cronshaw'),(15,48,'Lunch','McCarver'),(19,49,'Dinner','Boosey'),(1,50,'Lunch','Grigorian'),(2,51,'Guide','Satyford'),(12,52,'Break Fast','Fennessy'),(14,53,'Break Fast','Menchenton'),(20,54,'Dinner','Janowski'),(3,55,'Break Fast','Mor'),(11,56,'Guide','Courson'),(18,57,'Guide','Klehn'),(3,58,'Lunch','Hanbridge'),(5,59,'Dinner','Cowsby'),(15,60,'Dinner','Heake'),(11,61,'Guide','Deverell'),(1,62,'Dinner','Gerardin'),(18,63,'Break Fast','Gaskins'),(9,64,'Lunch','Flahive'),(1,65,'Break Fast','Rhelton'),(7,66,'Lunch','Rameaux'),(15,67,'Guide','Robertelli'),(8,68,'Guide','Sever'),(17,69,'Dinner','Pencot'),(14,70,'Guide','Pettett'),(5,71,'Dinner','Grayley'),(1,72,'Break Fast','Daintith'),(8,73,'Lunch','Mattusov'),(9,74,'Guide','Lingwood'),(18,75,'Break Fast','Willingam'),(8,76,'Lunch','Wimms'),(15,77,'Break Fast','Croser'),(9,78,'Dinner','Feeham'),(1,79,'Dinner','Dunnico'),(16,80,'Lunch','Colliver'),(5,81,'Dinner','Severs'),(17,82,'Dinner','Gillum'),(20,83,'Dinner','Minster'),(14,84,'Guide','Mogford'),(16,85,'Lunch','Greaser'),(18,86,'Break Fast','Brignell'),(7,87,'Break Fast','Douty'),(17,88,'Lunch','Aiskovitch'),(5,89,'Lunch','Chastanet'),(15,90,'Dinner','Kinsman'),(2,91,'Break Fast','O\'Siaghail'),(9,92,'Guide','Gouth'),(20,93,'Dinner','Varley'),(4,94,'Dinner','Quaif'),(3,95,'Guide','Dundendale'),(14,96,'Dinner','Saberton'),(14,97,'Dinner','Dudney'),(1,98,'Guide','Orsman'),(12,99,'Guide','Brammer'),(10,100,'Guide','Hazeman');

CREATE TABLE `hotel` (
  `hotel_id` int NOT NULL AUTO_INCREMENT,
  `location_id` int DEFAULT NULL,
  `hotel_name` varchar(30) DEFAULT NULL,
  `hotel_price_per_night` int DEFAULT NULL,
  `hotel_rating` decimal(2,1) DEFAULT NULL,
  `cust_id` int DEFAULT NULL,
  PRIMARY KEY (`hotel_id`),
  KEY `hotel_customer_fk` (`cust_id`),
  KEY `hotel_location_fk` (`location_id`),
  CONSTRAINT `hotel_customer_fk` FOREIGN KEY (`cust_id`) REFERENCES `customer` (`cust_id`),
  CONSTRAINT `hotel_location_fk` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`),
  CONSTRAINT `hotel_cust_id_nn` CHECK ((`cust_id` is not null)),
  CONSTRAINT `hotel_location_id_nn` CHECK ((`location_id` is not null)),
  CONSTRAINT `hotel_name_nn` CHECK ((`hotel_name` is not null)),
  CONSTRAINT `hotel_price_per_night_gt_zero` CHECK ((`hotel_price_per_night` > 0)),
  CONSTRAINT `hotel_price_per_night_nn` CHECK ((`hotel_price_per_night` is not null)),
  CONSTRAINT `hotel_rating_nn` CHECK ((`hotel_rating` is not null)),
  CONSTRAINT `hotel_rating_range` CHECK ((`hotel_rating` between 0.0 and 5.0))
) ;
INSERT INTO `hotel` VALUES (1,8,'Hotel Blue Lagoon',14588,1.7,90),(2,16,'Hotel Grand Palace',17492,2.1,4),(3,23,'Sunset Inn',9086,2.7,56),(4,14,'Mountain Retreat',17721,2.5,62),(5,5,'Seaside Resort',5995,4.5,58),(6,5,'Urban Oasis',13311,1.4,77),(7,23,'Heritage Hotel',29778,1.8,75),(8,8,'Desert Mirage',29866,4.8,93),(9,7,'Royal Castle',5298,3.2,61),(10,4,'Skyline Suites',20863,3.1,51),(11,22,'Forest Lodge',29046,2.4,92),(12,3,'Beachfront Bliss',18860,2.3,23),(13,4,'City Center Hotel',11797,1.9,31),(14,4,'Lakeside Lodge',23054,4.8,57),(15,25,'Historic Haven',25515,1.5,96),(16,9,'Luxury Palace',18420,4.2,29),(17,1,'Cozy Cottage',18423,3.7,20),(18,18,'Boutique Hotel',18179,1.3,100),(19,22,'Grand Hotel',14498,2.3,51),(20,4,'Riverside Inn',11207,4.5,8),(21,21,'Hilltop Haven',17372,4.5,1),(22,24,'Park View Hotel',28675,4.4,53),(23,1,'Seaview Hotel',11994,1.4,10),(24,18,'Downtown Delight',21645,3.1,99),(25,17,'Countryside Inn',27623,1.4,52),(26,12,'Majestic Manor',25756,2.7,46),(27,1,'Garden Inn',15231,4.8,72),(28,24,'Modern Marvel',22945,4.4,16),(29,18,'Classic Inn',25527,3.9,11),(30,10,'Tropical Paradise',21973,2.4,86),(31,16,'Eco Lodge',18237,4.8,68),(32,22,'Mountain View',17143,1.5,30),(33,12,'Urban Retreat',17858,4.0,93),(34,6,'Seaside Escape',9380,4.3,95),(35,8,'Luxury Lodge',20038,2.0,40),(36,12,'Historic Landmark',21291,2.7,92),(37,8,'Downtown Oasis',6569,2.3,56),(38,15,'Riverfront Hotel',22939,4.2,78),(39,19,'Coastal Retreat',4639,4.5,50),(40,18,'Grand Oasis',25022,3.7,92),(41,11,'Mountain Inn',11121,1.1,21),(42,18,'Royal Resort',11791,4.6,2),(43,4,'Lakeview Lodge',27379,3.9,52),(44,10,'Urban Escape',16249,3.0,45),(45,9,'Sunnyvale Hotel',9307,1.6,41),(46,22,'Heritage Haven',13230,4.3,83),(47,1,'Oceanfront Inn',20629,1.5,62),(48,25,'Countryside Retreat',15305,2.6,64),(49,9,'City Lights Hotel',6245,4.3,57),(50,5,'Sky High Inn',4807,4.1,44);

CREATE TABLE `hotel_booking` (
  `hotel_booking_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int DEFAULT NULL,
  `hotel_id` int DEFAULT NULL,
  `no_of_rooms` int DEFAULT NULL,
  `check_in_date` date DEFAULT NULL,
  `check_out_date` date DEFAULT NULL,
  PRIMARY KEY (`hotel_booking_id`),
  KEY `booking_id` (`booking_id`),
  KEY `hotel_id` (`hotel_id`),
  CONSTRAINT `hotel_booking_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `hotel_booking_ibfk_2` FOREIGN KEY (`hotel_id`) REFERENCES `hotel` (`hotel_id`),
  CONSTRAINT `hotel_check_out_gt_check_in` CHECK ((`check_out_date` > `check_in_date`))
) ;
INSERT INTO `hotel_booking` VALUES (1,34,19,1,'2023-08-09','2023-08-10'),(2,35,36,5,'2023-06-24','2023-06-25'),(3,36,35,7,'2023-08-06','2023-08-07'),(4,37,43,4,'2023-09-18','2023-09-19'),(5,38,48,5,'2023-07-20','2023-07-21'),(6,39,17,3,'2023-06-26','2023-06-27'),(7,40,12,2,'2024-03-28','2024-03-29'),(8,41,40,2,'2023-08-13','2023-08-14'),(9,42,33,2,'2023-10-27','2023-10-28'),(10,43,5,1,'2024-03-19','2024-03-20'),(11,44,18,1,'2024-06-06','2024-06-07'),(12,45,8,1,'2023-07-18','2023-07-19'),(13,46,39,4,'2024-04-14','2024-04-15'),(14,47,24,4,'2024-02-21','2024-02-22'),(15,48,23,3,'2023-06-17','2023-06-18'),(16,49,32,7,'2024-02-09','2024-02-10'),(17,50,37,3,'2023-10-29','2023-10-30'),(18,51,6,7,'2023-06-14','2023-06-15'),(19,52,6,7,'2023-09-07','2023-09-08'),(20,53,31,1,'2023-12-31','2024-01-01'),(21,54,24,4,'2024-02-10','2024-02-11'),(22,55,44,5,'2023-07-18','2023-07-19'),(23,56,20,3,'2024-01-16','2024-01-17'),(24,57,5,1,'2024-05-08','2024-05-09'),(25,58,45,4,'2024-06-01','2024-06-02'),(26,59,31,7,'2024-04-04','2024-04-05'),(27,60,8,5,'2024-05-12','2024-05-13'),(28,61,12,5,'2024-02-04','2024-02-05'),(29,62,29,2,'2023-07-29','2023-07-30'),(30,63,32,4,'2024-04-08','2024-04-09'),(31,64,29,5,'2024-01-15','2024-01-16'),(32,65,37,7,'2024-02-07','2024-02-08');

CREATE TABLE `location` (
  `location_id` int NOT NULL AUTO_INCREMENT,
  `location_name` varchar(20) DEFAULT NULL,
  `location_address` varchar(50) DEFAULT NULL,
  `location_description` varchar(250) DEFAULT 'description unavailable',
  PRIMARY KEY (`location_id`),
  CONSTRAINT `location_address_nn` CHECK ((`location_address` is not null)),
  CONSTRAINT `location_name_nn` CHECK ((`location_name` is not null))
);
INSERT INTO `location` VALUES (1,'Mazar-e-Quaid','Karachi, Sindh','The final resting place of Muhammad Ali Jinnah, the founder of Pakistan.'),(2,'Badshahi Mosque','Lahore, Punjab','One of the largest mosques in the world and a major tourist attraction.'),(3,'Faisal Mosque','Islamabad, Islamabad Capital Territory','The largest mosque in Pakistan, located in the capital city.'),(4,'Minar-e-Pakistan','Lahore, Punjab','A national monument built to commemorate the Lahore Resolution.'),(5,'Shah Faisal Mosque','Islamabad, Islamabad Capital Territory','Famous for its contemporary design and large prayer capacity.'),(6,'Mohenjo-Daro','Larkana, Sindh','An ancient Indus Valley Civilization city, one of the world’s earliest major urban settlements.'),(7,'Quaid-e-Azam House','Karachi, Sindh','A museum dedicated to the life of Muhammad Ali Jinnah.'),(8,'Pakistan Monument','Islamabad, Islamabad Capital Territory','A national monument representing the four provinces of Pakistan.'),(9,'Lahore Fort','Lahore, Punjab','A citadel in the city of Lahore and a UNESCO World Heritage site.'),(10,'Derawar Fort','Bahawalpur, Punjab','A large square fortress in the Cholistan Desert.'),(11,'Ranikot Fort','Jamshoro, Sindh','The largest fort in the world, also known as The Great Wall of Sindh.'),(12,'Khyber Pass','Khyber Pakhtunkhwa','A mountain pass connecting Pakistan and Afghanistan.'),(13,'Makli Necropolis','Thatta, Sindh','One of the largest funerary sites in the world, housing over a million tombs.'),(14,'Hiran Minar','Sheikhupura, Punjab','A Mughal era complex built in memory of the Emperor Jahangir’s pet deer.'),(15,'Rohtas Fort','Jhelum, Punjab','A historical garrison fort built by the Afghan king Sher Shah Suri.'),(16,'Neelum Valley','Azad Kashmir','A valley in the northern part of Azad Kashmir, known for its scenic beauty and lush greenery.'),(17,'Swat Valley','Swat, Khyber Pakhtunkhwa','A valley and an administrative district in the Khyber Pakhtunkhwa province, known for its stunning landscapes.'),(18,'Hunza Valley','Gilgit-Baltistan','A mountainous valley in the Gilgit-Baltistan region, famous for its breathtaking scenery.'),(19,'Skardu Valley','Gilgit-Baltistan','A valley in Gilgit-Baltistan, known for its rugged beauty and as a gateway to some of the world’s highest peaks.'),(20,'Kalash Valley','Chitral, Khyber Pakhtunkhwa','A valley in Chitral, inhabited by the Kalash people, known for their unique culture and festivals.'),(21,'Shigar Valley','Gilgit-Baltistan','A valley in Gilgit-Baltistan, known for its beautiful landscapes and historical Shigar Fort.'),(22,'Chitral Valley','Chitral, Khyber Pakhtunkhwa','A valley in the Khyber Pakhtunkhwa province, known for its stunning natural beauty and rich culture.'),(23,'Gupis Valley','Gilgit-Baltistan','A valley in Gilgit-Baltistan, famous for its serene environment and lush greenery.'),(24,'Astore Valley','Gilgit-Baltistan','A valley in the Gilgit-Baltistan region, known for its picturesque landscapes and trekking routes.'),(25,'Naltar Valley','Gilgit-Baltistan','A valley near Gilgit, known for its beautiful lakes and ski resort.');

CREATE TABLE `payment` (
  `Payment_id` int NOT NULL,
  `booking_id` int DEFAULT NULL,
  `payment_ammount` decimal(10,2) DEFAULT NULL,
  `payment_method` enum('cash','credit_card','debit_card','paypal','bank_transfer') DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  PRIMARY KEY (`Payment_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ;
INSERT INTO `payment` VALUES (1,1,46947.00,'cash','2023-07-19'),(2,2,158551.00,'debit_card','2024-02-04'),(3,3,51771.00,'debit_card','2024-01-21'),(4,4,178977.00,'paypal','2023-12-30'),(5,5,26662.00,'paypal','2023-09-07'),(6,6,133853.00,'bank_transfer','2023-07-12'),(7,7,72047.00,'credit_card','2024-04-02'),(8,8,160123.00,'cash','2024-04-25'),(9,9,45004.00,'cash','2024-06-06'),(10,10,122990.00,'paypal','2023-09-19'),(11,11,36027.00,'debit_card','2023-12-10'),(12,12,46744.00,'debit_card','2023-12-14'),(13,13,118418.00,'bank_transfer','2024-02-23'),(14,14,157517.00,'paypal','2023-06-30'),(15,15,34113.00,'paypal','2024-05-28'),(16,16,153496.00,'paypal','2024-02-23'),(17,17,112947.00,'bank_transfer','2023-10-21'),(18,18,117488.00,'cash','2024-01-20'),(19,19,133640.00,'debit_card','2023-09-17'),(20,20,112497.00,'cash','2024-04-24'),(21,21,72156.00,'cash','2023-08-08'),(22,22,41313.00,'cash','2023-07-08'),(23,23,85521.00,'paypal','2023-09-26'),(24,24,128456.00,'cash','2023-11-06'),(25,25,139685.00,'credit_card','2024-04-02'),(26,26,197238.00,'cash','2023-10-13'),(27,27,36586.00,'paypal','2023-07-19'),(28,28,80210.00,'bank_transfer','2024-02-15'),(29,29,76525.00,'debit_card','2023-11-08'),(30,30,146370.00,'credit_card','2023-07-18'),(31,31,97129.00,'paypal','2024-01-10'),(32,32,44584.00,'bank_transfer','2023-12-03'),(33,33,140893.00,'bank_transfer','2023-08-09'),(34,34,110474.00,'bank_transfer','2023-07-25'),(35,35,84447.00,'debit_card','2024-06-07'),(36,36,128509.00,'cash','2024-04-01'),(37,37,139197.00,'cash','2024-02-22'),(38,38,158225.00,'bank_transfer','2024-03-24'),(39,39,104948.00,'debit_card','2024-05-25'),(40,40,187201.00,'cash','2023-11-03'),(41,41,37573.00,'cash','2024-03-05'),(42,42,109088.00,'paypal','2024-01-23'),(43,43,137917.00,'bank_transfer','2024-01-17'),(44,44,83953.00,'cash','2024-04-26'),(45,45,39632.00,'debit_card','2024-06-07'),(46,46,20667.00,'paypal','2023-10-19'),(47,47,108387.00,'bank_transfer','2023-11-16'),(48,48,88399.00,'credit_card','2024-06-09'),(49,49,98275.00,'debit_card','2023-09-21'),(50,50,115749.00,'credit_card','2023-12-22'),(51,51,63698.00,'debit_card','2023-06-19'),(52,52,42619.00,'debit_card','2023-06-28'),(53,53,157090.00,'debit_card','2023-08-08'),(54,54,37312.00,'cash','2024-04-30'),(55,55,89830.00,'debit_card','2024-04-09'),(56,56,74357.00,'bank_transfer','2023-07-22'),(57,57,106222.00,'credit_card','2024-01-21'),(58,58,54105.00,'debit_card','2024-02-05'),(59,59,109441.00,'paypal','2024-02-06'),(60,60,136062.00,'bank_transfer','2023-08-13'),(61,61,161943.00,'credit_card','2024-06-03'),(62,62,197276.00,'debit_card','2024-02-21'),(63,63,45261.00,'debit_card','2024-05-16'),(64,64,109691.00,'credit_card','2023-06-11'),(65,65,72027.00,'debit_card','2024-04-12'),(66,66,108725.00,'credit_card','2023-10-29'),(67,67,118669.00,'bank_transfer','2024-01-13'),(68,68,67075.00,'debit_card','2023-07-19'),(69,69,50745.00,'debit_card','2023-10-24'),(70,70,44145.00,'cash','2024-03-09'),(71,71,157466.00,'credit_card','2023-08-24'),(72,72,73695.00,'paypal','2024-01-23'),(73,73,103415.00,'cash','2023-08-05'),(74,74,199208.00,'bank_transfer','2023-07-13'),(75,75,34879.00,'debit_card','2024-03-17'),(76,76,169144.00,'bank_transfer','2023-10-14'),(77,77,175700.00,'bank_transfer','2024-06-01'),(78,78,172775.00,'debit_card','2024-01-22'),(79,79,38319.00,'paypal','2024-01-31'),(80,80,174737.00,'credit_card','2023-11-15'),(81,81,74448.00,'paypal','2023-08-04'),(82,82,106336.00,'debit_card','2023-09-04'),(83,83,74674.00,'cash','2023-11-07'),(84,84,130365.00,'bank_transfer','2023-12-04'),(85,85,57646.00,'bank_transfer','2023-08-21'),(86,86,100667.00,'debit_card','2024-02-14'),(87,87,151610.00,'debit_card','2023-12-23'),(88,88,180508.00,'debit_card','2024-01-07'),(89,89,40991.00,'cash','2024-05-20'),(90,90,178687.00,'paypal','2024-04-29'),(91,91,174308.00,'debit_card','2023-09-18'),(92,92,72957.00,'cash','2023-09-13'),(93,93,132486.00,'bank_transfer','2023-10-07'),(94,94,191032.00,'paypal','2024-05-14'),(95,95,156672.00,'bank_transfer','2024-03-21'),(96,96,51057.00,'paypal','2024-06-07'),(97,97,139070.00,'cash','2023-09-28'),(98,98,165472.00,'paypal','2023-08-04'),(99,99,79911.00,'credit_card','2023-10-29'),(100,100,110905.00,'paypal','2024-03-15');

CREATE TABLE `stay` (
  `stay_id` int NOT NULL,
  `tour_id` int NOT NULL,
  `stay_name` varchar(100) NOT NULL,
  `stay_type` enum('hotel','location','restaurant','other') NOT NULL,
  `stay_reach_time` time NOT NULL,
  `stay_leave_time` time NOT NULL,
  `stay_day` tinyint DEFAULT NULL,
  PRIMARY KEY (`stay_id`),
  KEY `tour_id` (`tour_id`),
  CONSTRAINT `stay_ibfk_1` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`tour_id`)
);
INSERT INTO `stay` VALUES (1,1,'google.com.au','restaurant','07:32:54','09:25:21',1),(2,7,'theatlantic.com','location','11:41:00','07:21:21',1),(3,10,'ustream.tv','location','10:23:48','08:21:07',1),(4,18,'spotify.com','restaurant','06:51:31','07:29:06',1),(5,3,'geocities.com','restaurant','11:00:25','09:39:26',1),(6,4,'posterous.com','restaurant','10:47:12','10:05:33',1),(7,6,'psu.edu','other','10:59:37','11:51:07',1),(8,18,'abc.net.au','location','11:06:54','12:56:17',1),(9,12,'tumblr.com','location','09:49:21','08:42:50',1),(10,6,'bbb.org','hotel','06:42:50','10:35:01',2),(11,10,'digg.com','hotel','08:41:36','09:46:51',1),(12,3,'narod.ru','hotel','11:59:18','12:44:16',1),(13,15,'flickr.com','hotel','07:23:51','12:58:49',1),(14,7,'discovery.com','hotel','11:12:09','07:47:40',1),(15,6,'webnode.com','restaurant','08:40:11','08:46:31',2),(16,6,'census.gov','other','11:25:08','07:45:14',3),(17,15,'wiley.com','restaurant','10:58:41','08:31:57',1),(18,18,'com.com','hotel','09:33:54','07:23:27',2),(19,9,'state.tx.us','location','07:53:19','11:45:07',1),(20,20,'ifeng.com','hotel','08:46:12','07:32:18',1),(21,19,'alibaba.com','other','08:23:30','08:33:31',1),(22,2,'earthlink.net','other','07:05:12','07:40:53',1),(23,20,'china.com.cn','other','07:51:14','07:34:22',1),(24,14,'google.ru','location','07:26:07','11:35:10',1),(25,17,'goo.ne.jp','hotel','08:38:10','08:06:01',1),(26,19,'jiathis.com','restaurant','09:20:32','09:02:36',1),(27,2,'t.co','hotel','07:31:41','07:42:41',1),(28,14,'sogou.com','other','10:15:05','08:48:17',1),(29,14,'ft.com','location','08:06:37','09:51:56',2),(30,9,'businessweek.com','restaurant','09:29:42','11:38:43',1),(31,14,'artisteer.com','location','09:05:29','08:35:58',2),(32,5,'howstuffworks.com','location','07:13:42','11:15:49',1),(33,2,'ox.ac.uk','hotel','07:07:58','10:01:50',1),(34,3,'goo.gl','other','07:55:12','08:55:17',1),(35,18,'bing.com','other','11:34:09','12:57:15',2),(36,9,'dyndns.org','location','06:47:14','12:00:58',2),(37,7,'google.es','hotel','11:50:08','10:13:20',2),(38,13,'flickr.com','other','11:28:12','07:42:29',1),(39,3,'yahoo.com','restaurant','06:37:09','07:03:04',2),(40,9,'telegraph.co.uk','restaurant','07:36:47','12:58:41',2),(41,18,'webs.com','restaurant','10:42:04','07:19:32',3),(42,3,'clickbank.net','restaurant','08:57:30','09:43:58',2),(43,14,'booking.com','other','11:58:59','07:42:31',3),(44,5,'jigsy.com','restaurant','08:29:33','12:34:49',1),(45,19,'devhub.com','location','11:17:24','11:51:55',2),(46,20,'hhs.gov','other','10:56:53','11:50:13',2),(47,14,'mapquest.com','other','11:05:18','11:40:03',3),(48,18,'bluehost.com','restaurant','09:23:02','08:32:21',3),(49,3,'sakura.ne.jp','location','09:26:20','08:17:43',3),(50,17,'senate.gov','hotel','09:56:38','11:19:40',1),(51,8,'biblegateway.com','location','09:16:59','10:24:57',1),(52,6,'icq.com','other','07:58:41','12:06:19',3),(53,11,'ucoz.com','restaurant','10:50:42','09:23:13',1),(54,15,'slate.com','other','09:13:45','11:57:20',2),(55,17,'google.co.jp','hotel','09:45:20','11:46:01',2),(56,8,'yandex.ru','other','10:16:21','10:06:25',1),(57,14,'newsvine.com','restaurant','08:08:31','07:44:39',4),(58,11,'ask.com','restaurant','11:47:10','10:01:59',1),(59,7,'cloudflare.com','restaurant','11:51:06','09:08:48',2),(60,6,'google.nl','restaurant','11:42:14','08:27:00',4),(61,16,'yahoo.co.jp','restaurant','06:43:31','07:08:54',1),(62,20,'nyu.edu','hotel','07:50:14','11:01:12',2),(63,4,'globo.com','other','06:41:30','11:43:47',1),(64,14,'taobao.com','restaurant','07:44:39','12:38:28',4),(65,17,'cpanel.net','other','08:29:51','11:09:40',2),(66,6,'ebay.co.uk','restaurant','09:47:21','07:13:35',4),(67,8,'columbia.edu','location','09:44:17','11:55:01',2),(68,8,'scientificamerican.com','location','11:42:04','11:26:34',2),(69,10,'nasa.gov','location','08:55:41','07:32:11',2),(70,20,'irs.gov','other','10:06:36','11:03:31',3),(71,10,'topsy.com','other','08:40:04','08:48:11',2),(72,13,'yale.edu','location','08:34:31','10:51:29',2),(73,14,'ezinearticles.com','hotel','08:14:58','11:33:59',5),(74,9,'google.co.jp','restaurant','07:48:07','08:30:22',3),(75,8,'creativecommons.org','hotel','11:53:17','09:08:46',3),(76,17,'google.ca','other','08:13:19','08:03:41',3),(77,16,'ameblo.jp','other','11:32:49','07:15:47',2),(78,1,'newsvine.com','restaurant','08:59:13','07:04:37',2),(79,1,'1688.com','restaurant','07:11:25','09:50:09',2),(80,2,'goo.gl','hotel','07:25:00','08:29:15',2),(81,8,'ucoz.com','other','10:23:03','10:04:44',3),(82,17,'chicagotribune.com','location','11:17:44','08:38:29',3),(83,15,'youtu.be','other','08:53:58','12:17:16',2),(84,4,'plala.or.jp','restaurant','10:28:47','09:15:01',2),(85,19,'google.co.uk','location','11:41:38','07:58:41',2),(86,6,'si.edu','location','11:07:14','07:09:23',5),(87,19,'prweb.com','restaurant','08:08:27','12:00:06',3),(88,15,'meetup.com','other','11:11:23','07:19:23',3),(89,20,'t-online.de','hotel','08:45:02','07:16:29',3),(90,2,'slate.com','restaurant','08:59:38','10:59:44',2),(91,18,'csmonitor.com','hotel','07:13:28','07:35:50',4),(92,10,'shinystat.com','other','10:02:29','09:41:53',3),(93,2,'fda.gov','location','08:15:56','08:39:51',3),(94,12,'addtoany.com','hotel','06:41:13','08:51:12',1),(95,8,'technorati.com','other','08:34:11','12:19:31',4),(96,13,'bbb.org','hotel','08:32:32','12:18:18',3),(97,20,'google.com.au','hotel','11:13:44','11:10:35',4),(98,2,'github.io','location','07:55:19','11:08:10',3),(99,12,'posterous.com','other','09:05:11','11:49:43',1),(100,2,'furl.net','location','06:47:12','10:30:17',3);

CREATE TABLE `tour` (
  `tour_id` int NOT NULL AUTO_INCREMENT,
  `cust_id` int DEFAULT NULL,
  `tour_name` varchar(15) DEFAULT NULL,
  `tour_description` varchar(250) DEFAULT 'description unavailable',
  `tour_price` int DEFAULT NULL,
  `tour_max_ppl` int DEFAULT NULL,
  `tour_start_date` date NOT NULL,
  `tour_end_date` date NOT NULL,
  `tour_type` enum('custom','premade') DEFAULT NULL,
  PRIMARY KEY (`tour_id`),
  KEY `tour_customer_fk` (`cust_id`),
  CONSTRAINT `tour_customer_fk` FOREIGN KEY (`cust_id`) REFERENCES `customer` (`cust_id`),
  CONSTRAINT `tour_cust_id_nn` CHECK ((`cust_id` is not null)),
  CONSTRAINT `tour_end_gt_start_date` CHECK ((`tour_end_date` > `tour_start_date`)),
  CONSTRAINT `tour_max_ppl_gt_zero` CHECK ((`tour_max_ppl` > 0)),
  CONSTRAINT `tour_max_ppl_nn` CHECK ((`tour_max_ppl` is not null)),
  CONSTRAINT `tour_name_nn` CHECK ((`tour_name` is not null)),
  CONSTRAINT `tour_price_gt_zero` CHECK ((`tour_price` > 0)),
  CONSTRAINT `tour_price_nn` CHECK ((`tour_price` is not null))
);
INSERT INTO `tour` VALUES (1,97,'Agimba','Transfusion of Nonaut WBC into Central Art, Perc Approach',100884,8,'2023-07-23','2023-07-28','premade'),(2,75,'Rhybox','Removal of Nonaut Sub from L Elbow Jt, Open Approach',154583,9,'2024-02-12','2024-02-17','custom'),(3,80,'Pixoboo','Change Drainage Device in Upper Muscle, External Approach',128758,2,'2023-06-14','2023-06-19','premade'),(4,1,'Zoovu','Supplement Right Trunk Tendon with Synth Sub, Open Approach',129161,3,'2024-01-12','2024-01-17','custom'),(5,48,'Thoughtstorm','Revision of Bone Growth Stimulator in Skull, Open Approach',32511,7,'2024-04-18','2024-04-23','premade'),(6,8,'Buzzdog','Excision of Left Lower Extremity Lymphatic, Open Approach',114629,6,'2024-01-29','2024-02-03','custom'),(7,57,'Dabfeed','Dilate R Ulnar Art, Bifurc, w 2 Intralum Dev, Perc Endo',106343,7,'2023-09-07','2023-09-12','premade'),(8,60,'Twitterworks','Insertion of Ext Fix into L Metatarsophal Jt, Open Approach',157799,13,'2023-08-28','2023-09-02','custom'),(9,24,'Oloo','Fusion of Lum Jt, Ant Appr A Col, Open Approach',32909,4,'2023-07-22','2023-07-27','custom'),(10,56,'Rhynoodle','Fusion of 2-7 T Jt, Post Appr P Col, Perc Endo Approach',40270,12,'2023-10-24','2023-10-29','custom'),(11,64,'Tekfly','Fluoroscopy of Left Jugular Veins using H Osm Contrast',128956,11,'2023-09-05','2023-09-10','premade'),(12,18,'Voonder','Supplement Left Fibula with Synth Sub, Perc Approach',119265,7,'2023-07-14','2023-07-19','custom'),(13,58,'Kwimbee','Supplement L Metacarpophal Jt with Synth Sub, Perc Approach',38522,5,'2024-03-29','2024-04-03','premade'),(14,85,'InnoZ','Fragmentation in Right Upper Lobe Bronchus, Extern Approach',113354,13,'2023-09-01','2023-09-06','custom'),(15,79,'Oyoloo','Removal of Nonaut Sub from Tracheobronc Tree, Open Approach',139531,10,'2024-02-23','2024-02-28','custom'),(16,84,'Zoovu','Revision of Autol Sub in L Carpal, Open Approach',199135,11,'2024-04-08','2024-04-13','custom'),(17,91,'Mybuzz','Transfer R Hip Muscle with Skin, Subcu, Perc Endo Approach',137164,13,'2023-12-22','2023-12-27','custom'),(18,76,'Blogtags','Reposition R Low Extrem Bursa/Lig, Open Approach',127395,4,'2023-08-12','2023-08-17','custom'),(19,42,'Brainbox','Bypass Sup Vena Cava to R Pulm Vn w Nonaut Sub, Open',81428,11,'2023-07-25','2023-07-30','custom'),(20,55,'Roombo','Division of Left Rib, Percutaneous Endoscopic Approach',58930,13,'2024-03-02','2024-03-07','custom');

CREATE TABLE `tour_booking` (
  `tour_booking_id` int NOT NULL AUTO_INCREMENT,
  `tour_id` int DEFAULT NULL,
  `no_of_people` tinyint DEFAULT '1',
  `booking_id` int DEFAULT NULL,
  PRIMARY KEY (`tour_booking_id`),
  KEY `tbook_tour_id_fk` (`tour_id`),
  KEY `tbook_booking_id_fk` (`booking_id`),
  CONSTRAINT `tbook_booking_id_fk` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `tbook_tour_id_fk` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`tour_id`),
  CONSTRAINT `tbook_booking_id_nn` CHECK ((`booking_id` is not null)),
  CONSTRAINT `tbook_no_of_people_nn` CHECK ((`no_of_people` is not null)),
  CONSTRAINT `tbook_no_of_ppl_gt_zero` CHECK ((`no_of_people` > 0)),
  CONSTRAINT `tbook_tour_id_nn` CHECK ((`tour_id` is not null))
) ;
INSERT INTO `tour_booking` VALUES (1,16,13,67),(2,14,4,68),(3,9,9,69),(4,11,4,70),(5,2,4,71),(6,14,13,72),(7,5,1,73),(8,20,3,74),(9,19,10,75),(10,8,9,76),(11,2,4,77),(12,8,13,78),(13,20,9,79),(14,9,7,80),(15,16,13,81),(16,12,5,82),(17,6,4,83),(18,18,8,84),(19,20,13,85),(20,19,5,86),(21,19,8,87),(22,19,12,88),(23,12,1,89),(24,10,4,90),(25,17,6,91),(26,14,6,92),(27,5,11,93),(28,13,1,94),(29,1,10,95),(30,20,3,96),(31,15,6,97),(32,13,8,98),(33,5,2,99),(34,13,6,100);

CREATE TABLE `tour_hotel` (
  `hotel_id` int NOT NULL,
  `tour_id` int NOT NULL,
  PRIMARY KEY (`hotel_id`,`tour_id`),
  KEY `th_tour_id_fk` (`tour_id`),
  CONSTRAINT `th_hotel_id_fk` FOREIGN KEY (`hotel_id`) REFERENCES `hotel` (`hotel_id`),
  CONSTRAINT `th_tour_id_fk` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`tour_id`),
  CONSTRAINT `th_hotel_id_nn` CHECK ((`hotel_id` is not null)),
  CONSTRAINT `th_tour_id_nn` CHECK ((`tour_id` is not null))
) ;
INSERT INTO `tour_hotel` VALUES (8,1),(18,1),(7,2),(38,2),(7,3),(38,3),(1,4),(34,4),(13,5),(22,5),(12,6),(24,6),(9,7),(45,7),(5,8),(12,8),(2,9),(18,9),(8,10),(18,10),(2,11),(50,11),(1,12),(9,12),(19,13),(28,13),(2,14),(11,14),(8,15),(43,15),(13,16),(33,16),(2,17),(7,17),(9,18),(10,18),(16,19),(28,19),(10,20),(50,20);

CREATE TABLE `tour_location` (
  `tour_id` int NOT NULL,
  `location_id` int NOT NULL,
  PRIMARY KEY (`tour_id`,`location_id`),
  KEY `tl_location_id_fk` (`location_id`),
  CONSTRAINT `tl_location_id_fk` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`),
  CONSTRAINT `tl_tour_id_fk` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`tour_id`),
  CONSTRAINT `tl_location_id_nn` CHECK ((`location_id` is not null)),
  CONSTRAINT `tl_tour_id_nn` CHECK ((`tour_id` is not null))
) ;
INSERT INTO `tour_location` VALUES (3,1),(4,1),(12,1),(15,1),(18,1),(4,2),(8,3),(16,3),(9,4),(16,4),(2,5),(4,5),(12,5),(2,6),(5,6),(8,6),(10,7),(1,8),(3,9),(18,9),(19,9),(20,9),(1,10),(6,10),(9,10),(11,10),(14,10),(15,11),(7,12),(8,13),(11,13),(18,13),(20,13),(10,14),(13,14),(16,14),(1,15),(20,15),(5,16),(10,16),(13,16),(3,17),(17,17),(19,17),(6,18),(9,18),(6,19),(5,20),(12,20),(15,20),(17,20),(19,20),(11,21),(17,21),(7,22),(7,23),(13,23),(14,23),(2,25),(14,25);

CREATE TABLE `tour_transport` (
  `tour_id` int NOT NULL,
  `transport_id` int NOT NULL,
  PRIMARY KEY (`tour_id`,`transport_id`),
  KEY `tt_transport_id_fk` (`transport_id`),
  CONSTRAINT `tt_tour_id_fk` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`tour_id`),
  CONSTRAINT `tt_transport_id_fk` FOREIGN KEY (`transport_id`) REFERENCES `transport` (`transport_id`),
  CONSTRAINT `tt_tour_id_nn` CHECK ((`tour_id` is not null)),
  CONSTRAINT `tt_transport_id_nn` CHECK ((`transport_id` is not null))
);
INSERT INTO `tour_transport` VALUES (10,1),(12,1),(16,1),(7,2),(14,2),(16,2),(17,5),(15,7),(17,7),(9,8),(20,9),(12,10),(13,11),(2,12),(3,13),(7,15),(15,15),(11,20),(18,20),(1,22),(2,22),(14,22),(1,23),(19,23),(18,24),(4,25),(1,26),(5,26),(3,29),(4,31),(11,33),(4,35),(5,35),(8,35),(9,35),(10,38),(3,39),(2,40),(20,41),(6,42),(13,42),(8,49),(1,50),(6,50),(19,50);

CREATE TABLE `transport` (
  `transport_id` int NOT NULL,
  `location_id` int DEFAULT NULL,
  `cust_id` int DEFAULT NULL,
  `transport_availability` enum('available','unavailable') DEFAULT 'available',
  `transport_price` int DEFAULT NULL,
  `transport_type` enum('car','motor bike','bus','others') DEFAULT NULL,
  PRIMARY KEY (`transport_id`),
  KEY `transport_customer_fk` (`cust_id`),
  CONSTRAINT `transport_customer_fk` FOREIGN KEY (`cust_id`) REFERENCES `customer` (`cust_id`),
  CONSTRAINT `transport_availability_nn` CHECK ((`transport_availability` is not null)),
  CONSTRAINT `transport_cust_id_nn` CHECK ((`cust_id` is not null)),
  CONSTRAINT `transport_location_id_nn` CHECK ((`location_id` is not null)),
  CONSTRAINT `transport_price_gt_zero` CHECK ((`transport_price` > 0)),
  CONSTRAINT `transport_price_nn` CHECK ((`transport_price` is not null)),
  CONSTRAINT `transport_type_nn` CHECK ((`transport_type` is not null))
);
INSERT INTO `transport` VALUES (1,4,99,'available',32043,'bus'),(2,6,7,'unavailable',11975,'motor bike'),(3,7,24,'available',21986,'bus'),(4,22,8,'available',26207,'bus'),(5,16,94,'available',15217,'car'),(6,12,39,'unavailable',13650,'others'),(7,13,80,'unavailable',38970,'motor bike'),(8,18,16,'unavailable',35866,'car'),(9,22,56,'unavailable',26336,'others'),(10,23,75,'available',35287,'motor bike'),(11,18,91,'unavailable',30279,'car'),(12,10,61,'available',36938,'bus'),(13,13,41,'available',25222,'bus'),(14,23,25,'unavailable',20662,'bus'),(15,24,47,'available',28720,'car'),(16,20,34,'available',14249,'bus'),(17,19,84,'available',27898,'motor bike'),(18,20,49,'available',7291,'car'),(19,21,70,'unavailable',25428,'others'),(20,25,97,'available',8545,'bus'),(21,21,20,'available',29401,'car'),(22,20,66,'available',33474,'car'),(23,14,17,'available',2354,'motor bike'),(24,23,71,'unavailable',39901,'bus'),(25,22,57,'unavailable',7647,'others'),(26,23,61,'available',18218,'car'),(27,8,58,'available',21838,'motor bike'),(28,23,80,'unavailable',18276,'motor bike'),(29,25,41,'available',7141,'motor bike'),(30,8,78,'unavailable',20173,'car'),(31,6,34,'available',9992,'bus'),(32,23,95,'available',38594,'others'),(33,8,46,'unavailable',28137,'bus'),(34,4,51,'unavailable',2421,'bus'),(35,6,37,'unavailable',38586,'motor bike'),(36,4,100,'unavailable',37163,'motor bike'),(37,22,18,'available',36044,'bus'),(38,22,19,'available',32538,'others'),(39,3,38,'available',18477,'motor bike'),(40,10,88,'unavailable',20051,'bus'),(41,5,2,'unavailable',22885,'motor bike'),(42,3,73,'unavailable',1819,'motor bike'),(43,11,77,'available',16455,'bus'),(44,12,44,'unavailable',11595,'others'),(45,12,92,'unavailable',21715,'bus'),(46,14,72,'available',4176,'car'),(47,25,44,'available',9252,'motor bike'),(48,22,43,'available',16479,'others'),(49,22,56,'available',8065,'bus'),(50,21,33,'available',16613,'car');

CREATE TABLE `transport_booking` (
  `transport_booking_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int DEFAULT NULL,
  `transport_id` int DEFAULT NULL,
  `travel_date` date DEFAULT NULL,
  `no_of_seats` int DEFAULT NULL,
  PRIMARY KEY (`transport_booking_id`),
  KEY `booking_id` (`booking_id`),
  KEY `transport_id` (`transport_id`),
  CONSTRAINT `transport_booking_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `transport_booking_ibfk_2` FOREIGN KEY (`transport_id`) REFERENCES `transport` (`transport_id`)
) ;
INSERT INTO `transport_booking` VALUES (1,1,1,'2024-04-30',21),(2,2,27,'2023-12-29',13),(3,3,48,'2024-04-17',12),(4,4,25,'2023-11-01',17),(5,5,40,'2023-09-29',7),(6,6,14,'2024-06-02',6),(7,7,21,'2023-11-29',29),(8,8,8,'2024-01-29',6),(9,9,2,'2024-03-17',27),(10,10,40,'2024-06-05',33),(11,11,46,'2023-11-30',13),(12,12,10,'2024-05-14',13),(13,13,18,'2023-09-02',33),(14,14,20,'2024-06-06',20),(15,15,6,'2024-03-10',33),(16,16,25,'2024-04-06',5),(17,17,21,'2023-11-15',4),(18,18,26,'2023-08-17',37),(19,19,17,'2023-11-04',36),(20,20,17,'2024-03-05',35),(21,21,14,'2023-07-21',25),(22,22,50,'2024-02-25',5),(23,23,34,'2024-04-25',14),(24,24,21,'2023-07-22',24),(25,25,25,'2023-07-29',35),(26,26,38,'2023-12-04',29),(27,27,7,'2024-02-19',10),(28,28,26,'2023-10-06',9),(29,29,5,'2023-09-29',21),(30,30,38,'2024-01-12',8),(31,31,11,'2023-06-17',33),(32,32,13,'2024-02-16',14),(33,33,48,'2023-06-13',30);
/*!40000 ALTER TABLE `transport_booking` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
-- Extracted from the project report appendix. Review before running.
/*-------------Create FILMPRODUCTIONDB Database-------------*/
CREATE DATABASE FILMPRODUCTIONDB;

/*-------------Create PRODUCTION_COMPANY Table-------------*/
USE FILMPRODUCTIONDB;
CREATE TABLE PRODUCTION_COMPANY (
    CompanyID VARCHAR(10) PRIMARY KEY,
    CompanyName VARCHAR(150) NOT NULL,
    Country VARCHAR(50) NOT NULL
);

/*-------------Insert Values to PRODUCTION_COMPANY Table-------------*/
INSERT INTO PRODUCTION_COMPANY (CompanyID, CompanyName, Country) VALUES
('C01','Warner Bros Pictures','USA'),
('C02','Universal Studios','USA'),
('C03','Paramount Pictures','USA'),
('C04','Sony Pictures Entertainment','USA'),
('C05','20th Century Studios','USA'),
('C06','Netflix Studios','USA'),
('C07','Amazon MGM Studios','USA'),
('C08','Lionsgate Films','USA'),
('C09','Studio Ghibli','Japan'),
('C10','Toho Co. Ltd.','Japan'),
('C11','CJ Entertainment','South Korea'),
('C12','Village Roadshow Pictures','Australia'),
('C13','BBC Film','United Kingdom'),
('C14','Gaumont Film Company','France'),
('C15','Canal+ Studios','France'),
('C16','Walt Disney Pictures','USA'),
('C17','DreamWorks Pictures','USA'),
('C18','A24 Films','USA'),
('C19','Blumhouse Productions','USA'),
('C20','Legendary Pictures','USA'),
('C21','Focus Features','USA'),
('C22','Columbia Pictures','USA'),
('C23','Working Title Films','United Kingdom'),
('C24','Marvel Studios','USA'),
('C25','Pixar Animation Studios','USA');

/*-------------Create DIRECTOR Table-------------*/
CREATE TABLE DIRECTOR (
    DirectorID VARCHAR(10) PRIMARY KEY,
    DirectorName VARCHAR(150) NOT NULL,
    Nationality VARCHAR(50),
    ExperienceYears INT
);

/*-------------Insert Values to DIRECTOR Table-------------*/
INSERT INTO DIRECTOR (DirectorID, DirectorName, Nationality, ExperienceYears) VALUES
('D01','Christopher Nolan','United Kingdom',25),
('D02','Steven Spielberg','USA',40),
('D03','Martin Scorsese','USA',35),
('D04','Quentin Tarantino','USA',30),
('D05','James Cameron','Canada',35),
('D06','Denis Villeneuve','Canada',20),
('D07','Bong Joon-ho','South Korea',22),
('D08','Greta Gerwig','USA',12),
('D09','Guillermo del Toro','Mexico',28),
('D10','Hayao Miyazaki','Japan',45),
('D11','Ridley Scott','United Kingdom',38),
('D12','Peter Jackson','New Zealand',27),
('D13','Kathryn Bigelow','USA',26),
('D14','Wes Anderson','USA',23),
('D15','David Fincher','USA',29),
('D16','Taika Waititi','New Zealand',18),
('D17','Park Chan-wook','South Korea',24),
('D18','Sofia Coppola','USA',19),
('D19','Zack Snyder','USA',20),
('D20','Patty Jenkins','USA',17),
('D21','Jordan Peele','USA',10),
('D22','Chloe Zhao','China',9),
('D23','Alfonso Cuarón','Mexico',30),
('D24','Alejandro González Iñárritu','Mexico',32),
('D25','Ang Lee','Taiwan',33);

/*-------------Create ACTOR Table-------------*/
CREATE TABLE ACTOR (
    ActorID VARCHAR(10) PRIMARY KEY,
    ActorName VARCHAR(100) NOT NULL,
    BirthYear INT,
    Nationality VARCHAR(100)
);

/*-------------Insert Values to ACTOR Table-------------*/
INSERT INTO ACTOR (ActorID, ActorName, BirthYear, Nationality) VALUES
('A01','Leonardo DiCaprio',1974,'USA'),
('A02','Scarlett Johansson',1984,'USA'),
('A03','Brad Pitt',1963,'USA'),
('A04','Meryl Streep',1949,'USA'),
('A05','Tom Hanks',1956,'USA'),
('A06','Christian Bale',1974,'United Kingdom'),
('A07','Robert Downey Jr.',1965,'USA'),
('A08','Natalie Portman',1981,'USA'),
('A09','Joaquin Phoenix',1974,'USA'),
('A10','Emma Stone',1988,'USA'),
('A11','Ryan Gosling',1980,'Canada'), 
('A12','Jennifer Lawrence',1990,'USA'),
('A13','Denzel Washington',1954,'USA'),
('A14','Anne Hathaway',1982,'USA'),
('A15','Benedict Cumberbatch',1976,'United Kingdom'),
('A16','Margot Robbie',1990,'Australia'),
('A17','Keanu Reeves',1964,'Canada'),
('A18','Zendaya',1996,'USA'),
('A19','Timothée Chalamet',1995,'USA'),
('A20','Florence Pugh',1996,'United Kingdom'),
('A21','Song Kang-ho',1967,'South Korea'),
('A22','Gong Yoo',1979,'South Korea'),
('A23','Michelle Yeoh',1962,'Malaysia'),
('A24','Dev Patel',1990,'United Kingdom'),
('A25','Emma Watson',1990,'United Kingdom');

/*-------------Create GENRE Table-------------*/
CREATE TABLE GENRE (
    GenreID VARCHAR(10) PRIMARY KEY,
    GenreName VARCHAR(100) NOT NULL
);

/*-------------Insert Values to GENRE Table-------------*/
INSERT INTO GENRE (GenreID, GenreName) VALUES
('G01','Action'),
('G02','Adventure'),
('G03','Animation'),
('G04','Biography'),
('G05','Comedy'),
('G06','Crime'),
('G07','Documentary'),
('G08','Drama'),
('G09','Family'),
('G10','Fantasy'),
('G11','History'),
('G12','Horror'),
('G13','Mystery'),
('G14','Romance'),
('G15','Science Fiction'),
('G16','Thriller'),
('G17','War'),
('G18','Western'),
('G19','Musical'),
('G20','Sport'),
('G21','Superhero'),
('G22','Psychological'),
('G23','Historical Fiction'),
('G24','Dark Comedy'),
('G25','Cyberpunk');

/*-------------Create STREAMING_PLATFORM Table-------------*/
CREATE TABLE STREAMING_PLATFORM (
    PlatformID VARCHAR(10) PRIMARY KEY,
    PlatformName VARCHAR(100) NOT NULL,
    SubscriptionFee DECIMAL(8,2) NOT NULL,
    CountryAvailable VARCHAR(100)
);

/*-------------Insert Values to STREAMING_PLATFORM Table-------------*/
INSERT INTO STREAMING_PLATFORM 
(PlatformID, PlatformName, SubscriptionFee, CountryAvailable) VALUES
('P01','Netflix',15.99,'Global'),
('P02','Amazon Prime Video',14.99,'Global'),
('P03','Disney+',13.99,'Global'),
('P04','HBO Max',15.99,'USA'),
('P05','Hulu',12.99,'USA'),
('P06','Apple TV+',9.99,'Global'),
('P07','Paramount+',11.99,'USA'),
('P08','Peacock',7.99,'USA'),
('P09','Crunchyroll',9.99,'Global'),
('P10','YouTube Movies',0,'Global'),
('P11','Vudu',0,'USA'),
('P12','Rakuten TV',6.99,'Europe'),
('P13','iQIYI',8.99,'Asia'),
('P14','Viki',4.99,'Global'),
('P15','Tubi',0,'USA'),
('P16','Pluto TV',0,'USA'),
('P17','Shudder',6.99,'USA'),
('P18','Mubi',10.99,'Global'),
('P19','BritBox',8.99,'United Kingdom'),
('P20','Starz',9.99,'USA'),
('P21','Discovery+',8.99,'USA'),
('P22','ESPN+',9.99,'USA'),
('P23','Tencent Video',7.99,'China'),
('P24','Hotstar',6.99,'India'),
('P25','Sky Cinema',14.99,'United Kingdom');

/*-------------Create USER Table-------------*/
CREATE TABLE USER (
    UserID VARCHAR(10) PRIMARY KEY,
    UserName VARCHAR(100) NOT NULL,
    UserEmail VARCHAR(150) NOT NULL,
    UserPassword VARCHAR(255) NOT NULL,
    UserRole VARCHAR(30) NOT NULL,
    CreateDate DATE NOT NULL
);

/*-------------Insert Values to USER Table-------------*/
INSERT INTO USER 
(UserID, UserName, UserEmail, UserPassword, UserRole, CreateDate) VALUES
('U01','filmlover01','filmlover01@gmail.com','pass123','User','2023-01-15'),
('U02','cinefan22','cinefan22@yahoo.com','pass123','User','2023-02-10'),
('U03','moviebuff88','moviebuff88@gmail.com','pass123','User','2023-03-05'),
('U04','dramaqueen','dramaqueen@gmail.com','pass123','User','2023-04-20'),
('U05','actionhero','actionhero@gmail.com','pass123','User','2023-05-12'),
('U06','thrilleraddict','thrilleraddict@gmail.com','pass123','User','2023-06-01'),
('U07','romcomfan','romcomfan@gmail.com','pass123','User','2023-06-18'),
('U08','scifiworld','scifiworld@gmail.com','pass123','User','2023-07-02'),
('U09','horrornight','horrornight@gmail.com','pass123','User','2023-07-15'),
('U10','docguru','docguru@gmail.com','pass123','User','2023-08-01'),
('U11','seriesbinger','seriesbinger@gmail.com','pass123','User','2023-08-10'),
('U12','classicmovies','classicmovies@gmail.com','pass123','User','2023-08-25'),
('U13','animefan','animefan@gmail.com','pass123','User','2023-09-05'),
('U14','kdramawatcher','kdramawatcher@gmail.com','pass123','User','2023-09-20'),
('U15','movienerd','movienerd@gmail.com','pass123','User','2023-10-01'),
('U16','weekendviewer','weekendviewer@gmail.com','pass123','User','2023-10-15'),
('U17','fantasylover','fantasylover@gmail.com','pass123','User','2023-11-01'),
('U18','indiefilmfan','indiefilmfan@gmail.com','pass123','User','2023-11-18'),
('U19','hollywoodwatch','hollywoodwatch@gmail.com','pass123','User','2023-12-02'),
('U20','cinecritic','cinecritic@gmail.com','pass123','User','2023-12-20'),
('U21','globalviewer','globalviewer@gmail.com','pass123','User','2024-01-05'),
('U22','popcornfan','popcornfan@gmail.com','pass123','User','2024-01-18'),
('U23','streamingaddict','streamingaddict@gmail.com','pass123','User','2024-02-01'),
('U24','movieclub','movieclub@gmail.com','pass123','User','2024-02-15'),
('U25','bingemaster','bingemaster@gmail.com','admin123','Admin','2024-03-01');

/*-------------Create FILM Table-------------*/
CREATE TABLE FILM (
    FilmID VARCHAR(10) PRIMARY KEY,
    FilmTitle VARCHAR(150) NOT NULL,
    FilmType VARCHAR(10) NOT NULL,
    ReleaseDate DATE NOT NULL,
    Budget DECIMAL(15,2),
    CompanyID VARCHAR(10) NOT NULL,
    FOREIGN KEY (CompanyID) REFERENCES PRODUCTION_COMPANY(CompanyID)
);

/*-------------Insert Values to FILM Table-------------*/
INSERT INTO FILM 
(FilmID, FilmTitle, FilmType, ReleaseDate, Budget, CompanyID) VALUES
('F01','Eclipse Protocol','Movie','2018-01-01',150,'C01'),
('F02','Shadow Frontier','Movie','2020-01-01',120,'C02'),
('F03','Crimson Tidefall','Movie','2016-01-01',95,'C03'),
('F04','Neon Horizon','Movie','2022-01-01',180,'C04'),
('F05','Lost in Silence','Movie','2017-01-01',60,'C05'),
('F06','Quantum Drift','Movie','2021-01-01',200,'C06'),
('F07','Empire of Ash','Movie','2019-01-01',85,'C07'),
('F08','Midnight Pursuit','Movie','2015-01-01',70,'C08'),
('F09','Spirit of the Forest','Movie','2014-01-01',50,'C09'),
('F10','Titan Reborn','Movie','2023-01-01',220,'C10'),
('F11','Silent Waves','TV Series','2021-01-01',80,'C11'),
('F12','Broken Crown','TV Series','2020-01-01',90,'C12'),
('F13','Iron Shadows','Movie','2013-01-01',110,'C13'),
('F14','Golden Empire','Movie','2012-01-01',140,'C14'),
('F15','Echoes of War','Movie','2011-01-01',75,'C15'),
('F16','Celestial Bound','Movie','2019-01-01',160,'C16'),
('F17','Dark Resonance','Movie','2018-01-01',95,'C17'),
('F18','Hidden Truth','Movie','2017-01-01',55,'C18'),
('F19','Phantom Code','Movie','2022-01-01',130,'C19'),
('F20','The Final Orbit','Movie','2023-01-01',210,'C20'),
('F21','Crimson Legacy','TV Series','2019-01-01',85,'C21'),
('F22','Starlight Avenue','Movie','2016-01-01',65,'C22'),
('F23','Fallen Kingdom','Movie','2015-01-01',145,'C23'),
('F24','Rise of Legends','Movie','2021-01-01',175,'C24'),
('F25','Dreamscape','Movie','2014-01-01',100,'C25');

/*-------------Create EPISODE Table-------------*/
CREATE TABLE EPISODE (
    EpisodeID VARCHAR(10) PRIMARY KEY,
    FilmID VARCHAR(10) NOT NULL,
    SeasonNumber INT NOT NULL,
    EpisodeTitle VARCHAR(100) NOT NULL,
    EpisodeNumber INT NOT NULL,
    Duration INT NOT NULL,
    ReleaseDate DATE NOT NULL,
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID)
);

/*-------------Insert Values to EPISODE Table-------------*/
INSERT INTO EPISODE
(EpisodeID, FilmID, SeasonNumber, EpisodeNumber, EpisodeTitle, Duration, ReleaseDate) VALUES
('E01','F11',1,1,'The Awakening',45,'2021-03-01'),
('E02','F11',1,2,'Rising Tides',46,'2021-03-08'),
('E03','F11',1,3,'Deep Waters',44,'2021-03-15'),
('E04','F11',2,1,'Silent Storm',47,'2022-04-01'),
('E05','F11',2,2,'Breaking Waves',48,'2022-04-08'),
('E06','F11',2,3,'After the Calm',45,'2022-04-15'),
('E07','F12',1,1,'The Crown Falls',50,'2020-02-10'),
('E08','F12',1,2,'Betrayal',52,'2020-02-17'),
('E09','F12',1,3,'The Siege',49,'2020-02-24'),
('E10','F12',2,1,'New Alliances',51,'2021-03-05'),
('E11','F12',2,2,'Blood Oath',53,'2021-03-12'),
('E12','F12',2,3,'The Last Throne',54,'2021-03-19'),
('E13','F21',1,1,'Crimson Dawn',52,'2019-01-15'),
('E14','F21',1,2,'Shadows Rise',50,'2019-01-22'),
('E15','F21',1,3,'Broken Vows',51,'2019-01-29'),
('E16','F21',2,1,'The Return',53,'2020-02-12'),
('E17','F21',2,2,'Fallen Blade',54,'2020-02-19'),
('E18','F21',2,3,'Crimson Legacy',55,'2020-02-26'),
('E19','F11',3,1,'Tidal Shift',46,'2023-05-01'),
('E20','F11',3,2,'Beneath the Surface',47,'2023-05-08'),
('E21','F12',3,1,'Crown of Ashes',52,'2022-06-01'),
('E22','F12',3,2,'Kingdom Divided',53,'2022-06-08'),
('E23','F21',3,1,'The Crimson Pact',54,'2021-07-01'),
('E24','F21',3,2,'Final Reckoning',55,'2021-07-08'),
('E25','F21',3,3,'Legacy Renewed',56,'2021-07-15');

/*-------------Create FILM_DIRECTOR Table-------------*/
CREATE TABLE FILM_DIRECTOR (
    FilmID VARCHAR(10),
    DirectorID VARCHAR(10),
    DirectorRole VARCHAR(15),
    PRIMARY KEY (FilmID, DirectorID),
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID),
    FOREIGN KEY (DirectorID) REFERENCES DIRECTOR(DirectorID)
);

/*-------------Insert Values to FILM_DIRECTOR Table-------------*/
INSERT INTO FILM_DIRECTOR 
(FilmID, DirectorID, DirectorRole) VALUES
('F01','D01','Main Director'),
('F02','D02','Main Director'),
('F03','D03','Main Director'),
('F04','D04','Main Director'),
('F05','D05','Main Director'),
('F06','D06','Main Director'),
('F06','D03','Co-Director'),
('F07','D07','Main Director'),
('F08','D08','Main Director'),
('F09','D10','Main Director'),
('F10','D11','Main Director'),
('F11','D12','Main Director'),
('F11','D07','Co-Director'),
('F12','D13','Main Director'),
('F13','D14','Main Director'),
('F14','D15','Main Director'),
('F15','D16','Main Director'),
('F16','D17','Main Director'),
('F17','D18','Main Director'),
('F18','D19','Main Director'),
('F19','D20','Main Director'),
('F20','D21','Main Director'),
('F21','D22','Main Director'),
('F21','D12','Co-Director'),
('F22','D23','Main Director'),
('F23','D24','Main Director'),
('F24','D01','Main Director'),
('F25','D02','Main Director');

/*-------------Create FILM_CAST Table-------------*/
CREATE TABLE FILM_CAST (
    FilmID VARCHAR(10),
    ActorID VARCHAR(10),
    CharacterName VARCHAR(100) NOT NULL,
    RoleName VARCHAR(100) NOT NULL,
    PRIMARY KEY (FilmID, ActorID),
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID),
    FOREIGN KEY (ActorID) REFERENCES ACTOR(ActorID)
);

/*-------------Insert Values to FILM_CAST Table-------------*/
INSERT INTO FILM_CAST
(FilmID, ActorID, CharacterName, RoleName) VALUES
('F01','A01','Dr. Hayes','Lead'),
('F01','A02','Agent Mira','Supporting'),
('F02','A03','Commander Rex','Lead'),
('F02','A04','Senator Vale','Supporting'),
('F03','A05','Captain Ward','Lead'),
('F03','A06','Lt. Pierce','Supporting'),
('F04','A07','Titan X','Lead'),
('F04','A08','Nova','Supporting'),
('F05','A09','Ethan Cole','Lead'),
('F05','A10','Sarah Bloom','Supporting'),
('F06','A11','Dr. Orion','Lead'),
('F06','A12','Astra','Supporting'),
('F06','A13','General Knox','Supporting'),
('F07','A14','Queen Elara','Lead'),
('F07','A15','Lord Vane','Supporting'),
('F08','A16','Detective Shaw','Lead'),
('F08','A17','Victor Kane','Supporting'),
('F09','A21','Forest Spirit','Lead'),
('F09','A23','Elder Tree','Supporting'),
('F10','A07','Titan Prime','Lead'),
('F10','A03','Commander Steel','Supporting'),
('F11','A18','Maya Lin','Lead'),
('F11','A19','Daniel Ross','Supporting'),
('F12','A20','Princess Arin','Lead'),
('F12','A24','King Aldric','Supporting'),
('F13','A01','Marcus Kane','Lead'),
('F13','A06','Agent Cole','Supporting'),
('F14','A05','Emperor Sol','Lead'),
('F14','A02','Lady Seraph','Supporting'),
('F15','A13','Major Grant','Lead'),
('F15','A04','Nurse Clara','Supporting'),
('F16','A16','Astra Nova','Lead'),
('F16','A17','Commander Ray','Supporting'),
('F17','A08','Evelyn Stone','Lead'),
('F17','A11','Dr. Myles','Supporting'),
('F18','A09','Liam Hart','Lead'),
('F18','A12','Nora Finch','Supporting'),
('F19','A19','Alex Trent','Lead'),
('F19','A22','Hacker Jin','Supporting'),
('F20','A07','Captain Vega','Lead'),
('F20','A25','Luna Skye','Supporting'),
('F21','A21','Lord Kael','Lead'),
('F21','A24','Sir Roland','Supporting'),
('F22','A10','Emma Brooks','Lead'),
('F22','A14','Lucas Ray','Supporting'),
('F23','A03','King Thorne','Lead'),
('F23','A15','Knight Darius','Supporting'),
('F24','A02','Aurora','Lead'),
('F24','A18','Jade','Supporting'),
('F25','A05','Dreamer Kai','Lead'),
('F25','A23','Shadow Muse','Supporting');

/*-------------Create FILM_GENRE Table-------------*/
CREATE TABLE FILM_GENRE (
    FilmID VARCHAR(10),
    GenreID VARCHAR(10),
    PRIMARY KEY (FilmID, GenreID),
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID),
    FOREIGN KEY (GenreID) REFERENCES GENRE(GenreID)
);

/*-------------Insert Values to FILM_GENRE Table-------------*/
INSERT INTO FILM_GENRE (FilmID, GenreID) VALUES
('F01','G15'),
('F01','G16'),
('F02','G01'),
('F02','G16'),
('F03','G06'),
('F03','G08'),
('F04','G15'),
('F04','G10'),
('F05','G08'),
('F05','G14'),
('F06','G15'),
('F06','G01'),
('F07','G10'),
('F07','G02'),
('F08','G06'),
('F08','G16'),
('F09','G03'),
('F09','G09'),
('F10','G15'),
('F10','G21'),
('F11','G08'),
('F11','G13'),
('F12','G23'),
('F12','G08'),
('F13','G16'),
('F13','G06'),
('F14','G11'),
('F14','G23'),
('F15','G17'),
('F15','G08'),
('F16','G15'),
('F16','G10'),
('F17','G22'),
('F17','G16'),
('F18','G13'),
('F18','G08'),
('F19','G15'),
('F19','G22'),
('F20','G15'),
('F20','G02'),
('F21','G23'),
('F21','G10'),
('F22','G14'),
('F22','G05'),
('F23','G02'),
('F23','G18'),
('F24','G21'),
('F24','G01'),
('F25','G10'),
('F25','G15');

/*-------------Create STREAMING_RELEASE Table-------------*/
CREATE TABLE STREAMING_RELEASE (
    FilmID VARCHAR(10),
    PlatformID VARCHAR(10),
    ReleaseDate DATE NOT NULL,
    PRIMARY KEY (FilmID, PlatformID),
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID),
    FOREIGN KEY (PlatformID) REFERENCES STREAMING_PLATFORM(PlatformID)
);

/*-------------Insert Values to PRODUCTION_COMPANY Table-------------*/
INSERT INTO STREAMING_RELEASE (FilmID, PlatformID, ReleaseDate) VALUES
('F01','P01','2019-01-10'),
('F01','P03','2019-03-01'),
('F02','P01','2020-05-15'),
('F02','P04','2020-06-01'),
('F03','P02','2017-07-10'),
('F03','P05','2017-08-01'),
('F04','P01','2022-09-15'),
('F04','P06','2022-10-01'),
('F05','P03','2018-02-20'),
('F06','P01','2021-11-01'),
('F06','P02','2021-11-20'),
('F07','P04','2019-04-05'),
('F08','P05','2016-06-12'),
('F09','P01','2015-01-10'),
('F09','P09','2015-02-01'),
('F10','P03','2023-08-01'),
('F10','P01','2023-09-01'),
('F11','P02','2021-04-01'),
('F11','P01','2021-04-10'),
('F12','P04','2020-03-01'),
('F12','P07','2020-03-15'),
('F13','P01','2014-05-10'),
('F14','P02','2013-07-01'),
('F15','P03','2012-08-20'),
('F16','P01','2019-10-01'),
('F17','P06','2018-12-01'),
('F18','P18','2017-09-15'),
('F19','P01','2022-05-01'),
('F20','P03','2023-12-01'),
('F21','P04','2019-02-01'),
('F21','P01','2019-02-10'),
('F22','P02','2016-03-05'),
('F23','P03','2015-04-10'),
('F24','P01','2021-07-01'),
('F25','P06','2014-06-01');

/*-------------Create USER_WATCH Table-------------*/
CREATE TABLE USER_WATCH (
    UserID VARCHAR(10),
    FilmID VARCHAR(10),
    WatchDate DATE NOT NULL,
    CompletionStatus VARCHAR(30) NOT NULL,
    WatchDuration INT NOT NULL,
    PRIMARY KEY (UserID, FilmID),
    FOREIGN KEY (UserID) REFERENCES USER(UserID),
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID)
);

/*-------------Insert Values to USER_WATCH Table-------------*/
INSERT INTO USER_WATCH (UserID, FilmID, WatchDate, WatchDuration, CompletionStatus) VALUES
('U01','F01','2023-02-10',130,'Completed'),
('U02','F02','2023-03-12',120,'Completed'),
('U03','F03','2023-04-01',90,'In Progress'),
('U04','F04','2023-04-22',140,'Completed'),
('U05','F05','2023-05-18',105,'Completed'),
('U06','F06','2023-06-05',150,'Completed'),
('U07','F07','2023-06-25',95,'In Progress'),
('U08','F08','2023-07-10',102,'Completed'),
('U09','F09','2023-07-20',98,'Completed'),
('U10','F10','2023-08-05',155,'Completed'),
('U11','F11','2023-08-15',45,'In Progress'),
('U12','F12','2023-09-02',50,'Completed'),
('U13','F13','2023-09-18',121,'Completed'),
('U14','F14','2023-10-01',135,'Completed'),
('U15','F15','2023-10-12',80,'In Progress'),
('U16','F16','2023-11-05',138,'Completed'),
('U17','F17','2023-11-20',119,'Completed'),
('U18','F18','2023-12-01',101,'Completed'),
('U19','F19','2024-01-08',128,'Completed'),
('U20','F20','2024-01-22',148,'Completed'),
('U21','F21','2024-02-03',52,'In Progress'),
('U22','F22','2024-02-15',107,'Completed'),
('U23','F23','2024-02-20',142,'Completed'),
('U24','F24','2024-03-05',144,'Completed'),
('U25','F25','2024-03-15',116,'Completed');

/*-------------Create USER_REVIEW Table-------------*/
CREATE TABLE USER_REVIEW (
    ReviewID VARCHAR(10) PRIMARY KEY,
    FilmID VARCHAR(10) NOT NULL,
    Rating INT NOT NULL,
    ReviewDate DATE,
    ReviewText TEXT,
    UserID VARCHAR(10) NOT NULL,
    FOREIGN KEY (FilmID) REFERENCES FILM(FilmID),
    FOREIGN KEY (UserID) REFERENCES USER(UserID)
);

/*-------------Insert Values to USER_REVIEW Table-------------*/
INSERT INTO USER_REVIEW (ReviewID, UserID, FilmID, Rating, ReviewDate, ReviewText) VALUES
('R01','U01','F01',9,'2023-03-10','Amazing sci-fi visuals and strong performances.'),
('R02','U02','F02',8,'2023-04-12','Great action scenes but slightly predictable plot.'),
('R03','U03','F03',7,'2023-05-15','Solid drama with emotional depth.'),
('R04','U04','F04',9,'2023-06-01','Stunning effects and gripping storyline.'),
('R05','U05','F05',6,'2023-06-20','Decent film but pacing felt slow.'),
('R06','U06','F06',10,'2023-07-05','One of the best sci-fi movies I’ve seen.'),
('R07','U07','F07',8,'2023-07-18','Strong fantasy elements and good world-building.'),
('R08','U08','F08',7,'2023-08-02','Enjoyable thriller with good twists.'),
('R09','U09','F09',9,'2023-08-14','Beautiful animation and heartfelt story.'),
('R10','U10','F10',8,'2023-09-01','High production quality and action-packed.'),
('R11','U11','F11',9,'2023-09-10','Binge-worthy series with great characters.'),
('R12','U12','F12',8,'2023-09-22','Strong political drama with intense scenes.'),
('R13','U13','F13',7,'2023-10-05','Good crime thriller with suspense.'),
('R14','U14','F14',8,'2023-10-18','Historical elements were well executed.'),
('R15','U15','F15',6,'2023-11-01','War drama was emotional but predictable.'),
('R16','U16','F16',9,'2023-11-15','Fantasy visuals were outstanding.'),
('R17','U17','F17',7,'2023-12-02','Dark tone but engaging storyline.'),
('R18','U18','F18',8,'2023-12-15','Mystery kept me guessing until the end.'),
('R19','U19','F19',9,'2024-01-05','Great cyberpunk atmosphere and acting.'),
('R20','U20','F20',10,'2024-01-20','Epic space adventure with amazing visuals.'),
('R21','U21','F21',8,'2024-02-01','Strong character development in the series.'),
('R22','U22','F22',7,'2024-02-10','Light romantic comedy, fun to watch.'),
('R23','U23','F23',9,'2024-02-18','Adventure elements were thrilling.'),
('R24','U24','F24',8,'2024-03-01','Superhero action was exciting and intense.'),
('R25','U25','F25',7,'2024-03-10','Creative concept but could be deeper.');


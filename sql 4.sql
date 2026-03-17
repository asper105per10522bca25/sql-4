-- --------------------4
varchar(10)  'apple'
char(15) 'apple          '
char 255 fixed length string -> 3 byte
varchar 65k varying length string

TINYTEXT	255 bytes
TEXT	65,535 bytes (64 KB) -- FACEBOOK POST
MEDIUMTEXT	16,777,215 bytes (16 MB) -- JOB DESCRIPTION
LONGTEXT	4,294,967,295 bytes (4 GB) -- RESEARCH PAPERS, ENCYCLOPEADIA ETC


enum
GENDER ('MALE', 'FEMALE', 'OTHER')

VARCHAR
male
MALE
Male
MAle
 1 0 1 0 1 1 1 1 -> 1 byte
1024 byte 1 kB
1024 kb  -> 1 mb
1024 mb = 1gb

varchar(255) -> 1kb
apple
this is a larger sentence have more than 100 char-> 1kb

char(100) -> 8byte

use besantsql;

create table stringDataTypes (
name char(255),
address varchar(555),
gender enum('male','female','other'),

bio tinytext,
facebookPost text,
jobDescription mediumtext,
researchPaper longtext
);

describe stringDataTypes;
insert into stringDataTypes values ('amal','Bangalore, Electronic city phase 1, Karantaka','not available',
'hi iam amal and this is a  small bio about me, i love programming',
'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry s standard dummy text ever since the 1500s, ',
'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using Content here',
'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which dont look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isnt anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet. It uses a dictionary of over 200 Latin words, combined with a handful of model '
);
select * from stringDataTypes;


-- -------------5


create table person(
id int,
name varchar(255),
age int,
primary key (id)
);
insert into person (id, name, age) values (2,'b' , 20),
(3,'c' , 21),(4,'d' , 29),(5,'e' , 50),(6,'f' , 17);


insert into person (id, name,age) values (2,'c',26);


select * from person;

-- update & delete
update person set age = 21 where id = 1;
update person set age = 19 where id = 2;
set sql_safe_updates =0;

-- update query is used to update a column value in a table
update person set age = 19 where name ='b';

-- delete query is used to delete a row from table
delete from person where id = 2;
-- drop, truncate and delete

select * from person order by age asc;
select * from person order by age desc;
-- sort this table based on name


create database ktr1;
use ktr1;

-- bảng game
create table game(
	game_id varchar(5) primary key not null,
    game_name varchar(100) not null unique,
    genre varchar(50) not null, -- thể loại
    developer varchar(100) not null -- nhà phát triển
);

-- bảng trận đấu
create table matches(
	match_id varchar(5) primary key not null,
    game_id varchar(5) not null,
    arena_name varchar(100) not null, -- nhà thi đấu
    start_time datetime not null, -- giờ bắt đầu
    entry_fee decimal(10,2) not null, -- lệ phí tham gia
    foreign key(game_id) references game(game_id)
);

-- bảng người chơi
create table players(
	player_id varchar(5) primary key not null,
    nickname varchar(100) not null,
    email varchar(100) not null unique,
    rank_level varchar(50) not null -- thứ hạng
);

-- bảng đăng ký thi đấu
create table registrations(
	reg_id int primary key auto_increment,
    match_id varchar(5) not null,
    player_id varchar(5) not null,
    team_name varchar(50) not null,
    status varchar(20) not null,
    foreign key(match_id) references matches(match_id),
    foreign key(player_id) references players(player_id)
);

-- chèn dữ liệu vào bảng game
insert into game values
("G01","League of Legends","MOBA","Riot"),
("G02","Valorant","FPS","Riot"),
("G03","DOTA 2","MOBA","Valve"),
("G04","CS2","FPS","Valve");

-- chèn dữ liệu vào bảng matches
insert into matches values
("S01","G01","Stadium A","2025-11-10 18:00:00",500000.00),
("S02","G02","Studio B","2025-11-10 20:00:00",300000.00),
("S03","G01","Stadium A","2025-11-11 09:00:00",200000.00),
("S04","G04","Online Server","2025-11-12 14:00:00",150000.00);

-- chèn dữ liệu vào bảng players
insert into players values
("P01","Faker","faker@t1.com","Challenger"),
("P02","TenZ","tenz@sentinels.com","Radiant"),
("P03","S1mple","simple@navi.com","Global Elite");

-- chèn dữ liệu vào bảng registrations
insert into registrations(match_id,player_id,team_name,status) values
("S01","P01","T1","Confirmed"),
("S02","P02","Sentinels","Confirmed"),
("S01","P03","NAV","Canceled"),
("S04","P01","T1","Confirmed"),
("S03","P02","MixTeam","Pending");

-- Trận đấu 'S01' có quy mô lớn, tăng lệ phí thêm 15%
update matches
set entry_fee = entry_fee * 1.15
where match_id = "S01";

-- Cập nhật rank_level của Faker thành Legendary
update players
set rank_level = "Legendary"
where nickname = "Faker";

-- Xóa các đơn đăng ký có trạng thái Canceled
delete from registrations
where status = "Canceled";

-- Thêm ràng buộc entry_fee >= 0
alter table matches
add constraint chk_fee
check(entry_fee >= 0);

-- Thêm cột nationality vào bảng players
alter table players
add column nationality varchar(50)
after rank_level;

-- Liệt kê các trò chơi thuộc thể loại MOBA
select *
from game
where genre = "MOBA";

-- Lấy nickname và email của người chơi có tên chứa ký tự e
select nickname, email
from players
where nickname like "%e%";

-- Hiển thị danh sách trận đấu sắp xếp theo thời gian giảm dần
select match_id, arena_name, start_time
from matches
order by start_time desc;

-- Lấy ra 3 trận đấu có lệ phí thấp nhất
select *
from matches
order by entry_fee asc
limit 3;

-- Hiển thị game_name và genre, bỏ qua game đầu tiên và lấy 2 game tiếp theo
select game_name, genre
from game
limit 2 offset 1;

-- Giảm 20% lệ phí cho các trận đấu tại Online Server
update matches
set entry_fee = entry_fee * 0.8
where arena_name = "Online Server";

-- Liệt kê tất cả trò chơi và thời gian thi đấu tương ứng
select g.game_name,m.match_id,m.start_time
from game  as g
left join matches  as m
on g.game_id = m.game_id;

-- Tính tổng số đơn đăng ký theo từng trạng thái
select status,count(*) as total
from registrations
group by status;

-- Lấy các trận đấu có lệ phí thấp hơn trung bình
select *from matches
where entry_fee < (select avg(entry_fee)from matches);
use quanlythuvien;
create table nhat_ky_nguoi_dung(
	id_nhat_ky INT PRIMARY KEY,
	id_nguoi_dung INT,
	id_bai_viet INT,
	chuyen_muc VARCHAR(100),
	thoi_gian_doc_giay INT,
	ngay_ghi_nhat_ky DATE
);
insert into nhat_ky_nguoi_dung(id_nhat_ky,id_nguoi_dung,id_bai_viet,chuyen_muc,thoi_gian_doc_giay,ngay_ghi_nhat_ky)
values (1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
	(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
	(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
	(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
	(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
	(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
	(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
	(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
	(9, 2, 105, 'Thiet ke', 200, '2023-10-05');

select d.id_nguoi_dung,sum(d.thoi_gian_doc_giay) as  tong_thoi_gian_doc
from nhat_ky_nguoi_dung d
group by d.id_nguoi_dung
order by tong_thoi_gian_doc desc;

select d.chuyen_muc, count(d.chuyen_muc) as so_luot_doc
from nhat_ky_nguoi_dung d 
group by d.chuyen_muc
order by so_luot_doc;

select d.id_bai_viet, count(d.id_bai_viet)
from nhat_ky_nguoi_dung d
group by d.id_bai_viet 
having count(d.id_bai_viet)>1 
order by id_bai_viet;

select d.id_nguoi_dung,avg(d.thoi_gian_doc_giay)
from nhat_ky_nguoi_dung d
group by d.id_nguoi_dung 
having avg(d.thoi_gian_doc_giay)>350
order by id_nguoi_dung ;

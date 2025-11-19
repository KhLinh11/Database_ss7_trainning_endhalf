use quanlythuvien;
create table orderss (
	orderss_id INT PRIMARY KEY,
	guest_id INT,
	orderss_category VARCHAR(100),
	orderss_total INT,
	orderss_date DATE,
	orderss_satus VARCHAR(50) -- 'Completed', 'cancelled'
);

insert into orderss (orderss_id,guest_id,orderss_category,orderss_total,orderss_date,orderss_satus)
values (1, 101, 'Dien tu', 15000000, '2023-01-15', 'Completed'),
	(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Completed'),
    (3, 101, 'Dien tu', 8000000, '2023-02-10', 'Completed'),
	(4, 103, 'Gia dung', 5000000, '2023-02-12', 'cancelled'),
	(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Completed'),
	(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Completed'),
	(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Completed'),
	(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Completed'),
	(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Completed');
    
select a.guest_id,sum(a.orderss_total) as tong_chi_tieu
from orderss a
group by guest_id
order by tong_chi_tieu desc;

SELECT orderss_category,COUNT(orderss_id) AS so_luong_don
FROM orderss
GROUP BY orderss_category;

SELECT guest_id
FROM orderss
GROUP BY guest_id
HAVING COUNT(orderss_id) > 1;

SELECT orderss_category,sUM(orderss_total) AS tong_doanh_thu
FROM orderss
WHERE orderss_satus  = 'Completed'  
GROUP BY orderss_category                   
HAVING SUM(orderss_total) > 10000000;
-- Trước khi dùng hash index
explain analyze
select * from users where email = 'user250220@gmail.com';
/* 
 * Parallel Seq Scan on users (cost=0.00..14453.33 rows=1 width=39) (actual time=7.766..17.356 rows=0.33 loops=3)
 * Rows Removed by Filter: 333333
 * Execution Time: 140.377 ms
 * */

-- Sau khi dùng hash index
create index idx_email on users using hash (email);
explain analyze
select * from users where email = 'user250220@gmail.com';
/*
 * Index Scan using idx_email on users (cost=0.00..8.02 rows=1 width=39) (actual time=0.027..0.027 rows=1.00 loops=1)
 * Execution Time: 0.045 ms
 * */

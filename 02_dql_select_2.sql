/* 02_dql_select_2.sql

# ======================================================
# order by 절
# - 조회 결과(ResultSet)의 정렬 순서를 지정하는 구문
# - 특정 컬럼을 기준으로 삼아서 오름차순(ASC), 내림차순(DESC) 지정
# - 기준으로 삼은 컬럼이 여러 개 존재하면 그룹화된 정렬이 수행된다.
*/

-- 메뉴 테이블에서 메뉴명, 메뉴 가격을
-- 메뉴 가격 오름차순으로 조회

select
    menu_name,
    menu_price
from
    tbl_menu
order by
    menu_price asc;

-- 내림차순 조회
select
    menu_name,
    menu_price
from
    tbl_menu
order by
    menu_price desc;

-- 문자열 정렬
-- -> 유니코드 순서대로 정렬
select menu_name
from tbl_menu
order by menu_name asc;


-- 날짜 정렬
-- 과거 < 미래
USE EMPLOYEEDB; -- EMPLOYEEDB 사용



-- EMPLOYEE 테이블에서 이름, 입사 날짜를
-- 입사일 오름차순으로 조회
select emp_name, hire_date
from employee
order by hire_date asc;

-- menudb로 복귀
use menudb;




























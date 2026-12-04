/* SQL(Structured Query Language)
 - 구조화된 질의 언어
 - RDBMS에서 저장된 데이터를 관리, 조작하거나
   DB 구조를 제어할 때 사용하는 언어
 ## SQL 종류
 - DQL(Data Query Language) - 데이터 질의어
   - 테이블의 데이터를 검색/조회
   - SELECT
 - DML(Data Manipulation Language) - 데이터 조작 언어
   - 테이블에 저장된 값을 삽입, 수정, 삭제
   - INSERT, UPDATE, DELETE
 - DDL(Data Definition Language) - 데이터 정의 언어
 - DCL(Data Control Language)    - 데이터 제어 언어
 - TCL(Transaction Control Language) - 트랜잭션 제어 언어
 */

use menudb;

-- tbl_menu 테이블의 모든(*) 데이터(모든 행, 모든 열)를 조회
select * from tbl_menu;


-- 조회되는 컬럼(열)을 선택할 수 있다
    -- 메뉴 테이블에서 모든 메뉴의 메뉴명, 가격 조회하기
select menu_name, menu_price
from tbl_menu;

-- 메뉴 테이블에서 메뉴명, 카테고리 코드 조회하기
select menu_name, category_code
from tbl_menu;

-- 조회되는 컬럼에 연산 가능
-- 지정된 컬럼 내부 데이터(컴럼값) 마다 연산 적용

-- 메뉴 테이블에서 메뉴명, 가격, 부가세(10%), 부가세 포함 전체 가격
select 
    menu_name, 
    menu_price,
    menu_price * 0.1 as tax,
    menu_price + (menu_price) as tax_include
from 
    tbl_menu;

-- # ===================================================
-- # ResultSet : SELECT 조회 결과 행의 집합
-- # 컬럼명 as 별칭 : ResultSet에 표기되는 컬럼명에 별칭(alias) 부여 가능
-- # ===================================================


select 
    menu_name as 메뉴명,  -- 컬럼명 as 별칭
    menu_price as "메뉴 가격",  -- 컬럼명 as "별칭" -> 공백, 특수문자 별칭 지정
    menu_price * 0.1 부가세, -- 컬럼 별칭 (as 생략)
    menu_price * 1.1 "부가세 포함"
from 
    tbl_menu;

-- 산술 연산
select
    10 + 3,
    10 - 3,
    10 * 3,
    10 / 3,
    10 div 3, -- python == // (몫)
    10 % 3,
    10 mod 3; -- % == modulo (나머지)

-- # 문자열 연결 처리(이어쓰기)
-- # concat('abc', 'def') == 'abcdef'
-- # 메뉴 테이블에서 메뉴명, 메뉴 가격(원) 조회

-- '' -> 문자열 데이터
-- "" -> 컬럼명
select
    menu_name "메뉴명",
    concat(menu_price, '원') "메뉴 가격(원)"
from
    tbl_menu;


-- # DISTINCT 컬럼 값 중복 제거
-- # - 지정된 컬럼의 값이 중복되는  행을 제거해서 조회

-- 해당 식당에 존재하는 메뉴 카테고리
select
    DISTINCT(category_code)
from 
    tbl_menu; -- 4,5,6,7,8,9,10,11,12











select 
    tm.*
from 
    tbl_menu tm
inner join
    tbl_category tc on tc.category_code = tm.category_code
where
    tm.category_code = 4
order by
    menu_price asc;

select * from tbl_category;





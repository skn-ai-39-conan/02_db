/*
### Q1.

상위 카테고리 코드가 null이 아닌 카테고리의 카테고리 코드와 카테고리명을 출력하세요. 

단, 카테고리명을 기준으로 내림차순 정렬하여 출력하세요.
*/

select * from tbl_category;

select 
    category_code,
    category_name
from tbl_category
where category_code is not null
order by category_name asc;

/*
### Q2.

메뉴명에 '밥'이 포함되고, 가격이 20,000원 이상 30,000원 이하인 메뉴의 메뉴명과 가격을 출력하세요.
*/

select * from tbl_menu;

select
    menu_name,
    menu_price
from
    tbl_menu
where menu_name like '%밥%' and menu_price BETWEEN 20000 and 30000;

/*
### Q3.

가격이 10,000원 미만이거나, 메뉴명에 김치가 포함되는 메뉴의 모든 컬럼을 출력하세요.

단, 가격을 기준으로 오름차순 정렬하고, 추가로 메뉴명을 기준으로 내림차순 정렬하여 출력하세요.
*/

select * from tbl_menu;

select
    *
from
    tbl_menu
where menu_price < 10000 or menu_name like '%김치%'
order by menu_price asc,
         menu_name desc;

/*
### Q4.

Q1에서 출력한 카테고리명 결과를 참고하여, 카테고리가 기타, 쥬스, 커피에 해당하지 않는 메뉴 중 메뉴 가격이 13,000원인 메뉴의 모든 컬럼을 출력하세요.

단, 주문이 불가능한 상품은 출력하지 않습니다.

- 참고 1. Q1 에서 출력한 결과
    
    !Untitled
    
- 참고 2. orderable_status의 컬럼값이 N이면 주문 불가
*/

select 
    tm.*,
    tb.*
from tbl_menu tm
join tbl_category tb on tm.category_code = tb.category_code
where tb.category_code not in (8, 9, 10)
        and tm.menu_price >= 13000;


/*
### Q5. 부서 미배정 직원

부서코드가 `NULL`인 직원의 사원번호, 직원명, 부서코드를 조회하세요. 사원번호가 큰 순서로 정렬하세요.
*/

use employeedb;

select * from department;
select * from employee;

select
    emp_id,
    emp_name,
    dept_code
from 
    employee
where
    dept_code is null
order by emp_id desc;


/*
직원명이 ‘전’으로 시작하고 급여가 2,000,000원 이상 4,000,000원 이하인 직원의 사원번호, 직원명, 급여를 조회하세요.
 사원번호가 작은 순서로 정렬하세요.
*/

select * from employee;

select
    emp_id,
    emp_name,
    SALARY
from 
    employee
where
    emp_name like '전%' and salary BETWEEN 2000000 and 4000000;


/*
급여가 2,000,000원 이하이거나 부서코드가 D8인 직원의 사원번호, 직원명, 부서코드, 급여를 조회하세요.
급여가 낮은 순서로 정렬하고, 급여가 같으면 사원번호가 큰 직원을 먼저 표시하세요.
*/

select * from employee;

select
    emp_id,
    emp_name,
    dept_code,
    salary
from
    employee
where
    (salary <= 2000000 or dept_code = "D8");

/*
부서가 배정된 재직 직원 중 부서코드가 D1, D5, D6에 해당하지 않고,
 급여가 2,400,000원 이상 4,000,000원 이하인 직원의 사원번호, 직원명, 부서코드, 급여를 조회하세요.
  사원번호가 작은 순서로 정렬하세요.
  재직 직원의 ENT_YN 값은 N입니다.
*/

select * from employee;

select
    emp_id,
    emp_name,
    dept_code,
    salary
from
    employee
where
    ENT_YN = "N"
    and dept_code not in ("D1", "D5", "D6")
    and salary BETWEEN 2400000 and 4000000;


/*
부서코드가 `D5` 또는 `D8`인 직원 중 보너스율이 등록된 직원의 사원번호, 직원명, 부서코드, 보너스율을 조회하세요.
 보너스율이 높은 순서로 정렬하고, 보너스율이 같으면 사원번호가 작은 직원을 먼저 표시하세요.
두 부서 조건은 `OR`로 묶으세요.
*/

select * from employee;

select 
    emp_id,
    emp_name,
    dept_code,
    bonus
from
    employee
where
    (dept_code = "D5" or dept_code = "D6")
    and bonus is not null
order by bonus desc,
         emp_id asc;



/*
재직 중이고 휴대폰 마지막 자리가 2인 직원 중 입사일이 가장 최근인 직원 3명의 사원번호, 직원명, 전화번호, 입사일, 퇴직여부를 출력하세요.

- 참고. 퇴사한 직원은 퇴직여부 컬럼값이 ‘Y’이고, 재직 중인 직원의 퇴직여부 컬럼값은 ‘N’
*/

select * from employee;

select
    emp_id,
    emp_name,
    phone,
    hire_date,
    ent_yn
from
    employee
where
    ent_yn = "N" and phone like '__________2'
order by hire_date desc
limit 3;


/*
재직 중인 ‘대리’들의 직원명, 직급명, 급여, 사원번호, 이메일, 전화번호, 입사일을 출력하세요.

단, 급여를 기준으로 내림차순 출력하세요.
*/

select * from employee;
select * from job;

select 
    e.emp_name,
    j.job_name,
    e.salary,
    emp_id,
    email,
    phone,
    hire_date
from 
    employee e
    join job j on e.JOB_CODE = j.JOB_CODE
where
    j.JOB_NAME = "대리"
    and e.ent_yn = "N"
order by e.SALARY desc;













-- # (root 관리자계정) 새로운 계정 user 생성

-- # - user
-- # - host: %는 모든 ip를 의미(아무데서나 접근 가능)
-- # - identified by 비밀번호 (대소문자 구분)
-- 변경 후 실행: 아래 비밀번호 자리에 직접 설정한 값을 입력하세요.
create user skn_ai@'%' identified by '<새 비밀번호>';

-- # 비밀번호 변경
-- # alter user skn_ai@'%' identified by '<새 비밀번호>';

-- # 새로운 database(schema) 생성 (database는 data가 저장된 파일)
create database menudb;
create database employeedb;
-- # create schema menudb;

show databases;

-- # skn_ai계정에게 menudb 데이터베이스 사용권한을 부여
grant all privileges on menudb.* to skn_ai@'%';
grant all privileges on employeedb.* to skn_ai@'%';

-- # skn_ai계정 부여 권한 확인
show grants for skn_ai@'%';



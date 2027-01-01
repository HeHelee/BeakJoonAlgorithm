-- 코드를 작성해주세요
-- 테이블이기에 조인을 해야 함.
-- 종류별로 일단 그룹을 묶어야 할거 같음.
-- 그룹 안에서 큰 걸 찾아야 할듯
-- 해당하는 그룹안에서 찾으려면 서브 쿼리를 찾아야 함.

SELECT I.ID, N.FISH_NAME AS NAME, I.LENGTH AS LENGTH
FROM FISH_INFO I JOIN FISH_NAME_INFO N
ON I.FISH_TYPE = N.FISH_TYPE
WHERE (I.FISH_TYPE, I.LENGTH) IN (SELECT FISH_TYPE, MAX(LENGTH) FROM FISH_INFO GROUP BY FISH_TYPE)
ORDER BY I.ID;
-- 코드를 작성해주세요
-- 자식의 Genotype과 부모의 Genotype을 & 연산 했을 때 1이면 자식을 포함, 0이면 자식을 포함하지 않음.
-- 자식의 Genotype과 부모의 Genotype을 & 연산 했을 때 1인 것만 골라서 추출 해야 함.
-- 자식의 id와 parent_id 간의 self_join이 필요한 상황
-- 0이 아닌걸 제외하고, 자식이 부모의 형질을 모두 포함해야 함. 하나만 포함해서는 안됨.
-- 즉 부모의 형질과 같은지를 보면 됨.


SELECT C.ID, C.GENOTYPE, P.GENOTYPE AS PARENT_GENOTYPE
FROM ECOLI_DATA C JOIN ECOLI_DATA P
ON C.PARENT_ID = P.ID
WHERE C.GENOTYPE & P.GENOTYPE = P.GENOTYPE
ORDER BY C.ID
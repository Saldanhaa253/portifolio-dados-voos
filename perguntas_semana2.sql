-- Verificação: aeroportos importados
SELECT * FROM aeroportos;

-- JOIN: voos com cidade e região de origem
SELECT v.id_voo, v.origem, a.cidade, a.regiao
FROM voos_ficticios v
JOIN aeroportos a ON v.origem = a.codigo
LIMIT 10;

-- Voos por região de origem
SELECT a.regiao, COUNT(*) AS total_voos
FROM voos_ficticios v
JOIN aeroportos a ON v.origem = a.codigo
GROUP BY a.regiao;

-- Atraso médio por região de origem
SELECT a.regiao, AVG(v.atraso_min) AS atraso_medio
FROM voos_ficticios v
JOIN aeroportos a ON v.origem = a.codigo
WHERE v.status = 'Realizado'
GROUP BY a.regiao
ORDER BY atraso_medio DESC;
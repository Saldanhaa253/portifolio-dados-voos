-- Projeto 1: Análise de voos fictícios com SQL
-- Tabela: voos_ficticios

-- Pergunta 1: quantos voos existem?
SELECT COUNT(*) FROM voos_ficticios;

-- Pergunta 2: quantos voos foram cancelados?
SELECT COUNT(*) FROM voos_ficticios WHERE status = 'Cancelado';

-- Pergunta 3: qual o atraso médio (só voos realizados)?
SELECT AVG(atraso_min) FROM voos_ficticios WHERE status = 'Realizado';

-- Pergunta 4: qual o maior atraso (só voos realizados)?
SELECT MAX(atraso_min) FROM voos_ficticios WHERE status = 'Realizado';

-- Pergunta 5: quantos voos cada companhia tem?
SELECT companhia, COUNT(*) FROM voos_ficticios GROUP BY companhia;

-- Pergunta 6: qual a receita total?
SELECT SUM(receita_reais) FROM voos_ficticios;

-- Pergunta 7: qual a receita por companhia?
SELECT companhia, SUM(receita_reais) FROM voos_ficticios GROUP BY companhia;

-- Pergunta 8: quantos voos saíram de GRU?
SELECT COUNT(*) FROM voos_ficticios WHERE origem = 'GRU';

-- Pergunta 9: quais as 5 maiores receitas?
SELECT id_voo, companhia, receita_reais
FROM voos_ficticios
ORDER BY receita_reais DESC
LIMIT 5;

-- Pergunta 10: quantos voos atrasaram mais de 60 minutos?
SELECT COUNT(*) FROM voos_ficticios
WHERE atraso_min > 60 AND status = 'Realizado';

-- Conferência: a soma das companhias deve ser igual ao total geral
SELECT
  (SELECT SUM(receita_reais) FROM voos_ficticios) AS total_geral,
  SUM(receita_total) AS soma_das_companhias
FROM (
  SELECT companhia, SUM(receita_reais) AS receita_total
  FROM voos_ficticios
  GROUP BY companhia
);
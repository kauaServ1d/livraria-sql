-- ============================================================
-- Livraria Saber — consultas de exemplo
-- Rode depois de importar o database.sql.
-- As 4 primeiras são as consultas do projeto original,
-- melhoradas; as demais são consultas novas de estudo.
-- ============================================================

USE LivrariaSaber;

-- ------------------------------------------------------------
-- 1) Título e preço de todos os livros, em ordem alfabética
--    (consulta original)
-- ------------------------------------------------------------
SELECT titulo, preco
FROM Livros
ORDER BY titulo ASC;

-- ------------------------------------------------------------
-- 2) Livros com estoque baixo (menos de 6 unidades),
--    dos mais críticos para os menos críticos
--    (consulta original, agora com colunas escolhidas e ordem)
-- ------------------------------------------------------------
SELECT titulo, autor, estoque
FROM Livros
WHERE estoque < 6
ORDER BY estoque ASC;

-- ------------------------------------------------------------
-- 3) Livros que custam mais de R$ 50, do mais caro ao mais
--    barato (consulta original)
-- ------------------------------------------------------------
SELECT titulo, autor, preco
FROM Livros
WHERE preco > 50.00
ORDER BY preco DESC;

-- ------------------------------------------------------------
-- 4) Livros da categoria 1 (Ficção)
--    (consulta original, agora mostrando o nome da categoria
--    com JOIN em vez de só o número)
-- ------------------------------------------------------------
SELECT l.titulo, l.autor, c.nome_categoria
FROM Livros AS l
INNER JOIN Categorias AS c
        ON c.id_categoria = l.id_categoria
WHERE l.id_categoria = 1
ORDER BY l.titulo ASC;

-- ------------------------------------------------------------
-- 5) Todos os livros com o nome da categoria (JOIN)
--    LEFT JOIN para o livro aparecer mesmo se estiver
--    sem categoria.
-- ------------------------------------------------------------
SELECT l.titulo, l.autor, l.preco, l.estoque,
       COALESCE(c.nome_categoria, 'Sem categoria') AS categoria
FROM Livros AS l
LEFT JOIN Categorias AS c
       ON c.id_categoria = l.id_categoria
ORDER BY categoria ASC, l.titulo ASC;

-- ------------------------------------------------------------
-- 6) Quantos livros e quantas unidades em estoque
--    existem em cada categoria
-- ------------------------------------------------------------
SELECT c.nome_categoria,
       COUNT(l.id_livro)          AS total_livros,
       COALESCE(SUM(l.estoque),0) AS unidades_em_estoque
FROM Categorias AS c
LEFT JOIN Livros AS l
       ON l.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nome_categoria
ORDER BY total_livros DESC, c.nome_categoria ASC;

-- ------------------------------------------------------------
-- 7) Valor total parado em estoque (preço x quantidade),
--    no geral e por categoria
-- ------------------------------------------------------------
SELECT SUM(preco * estoque) AS valor_total_estoque
FROM Livros;

SELECT c.nome_categoria,
       SUM(l.preco * l.estoque) AS valor_em_estoque
FROM Livros AS l
INNER JOIN Categorias AS c
        ON c.id_categoria = l.id_categoria
GROUP BY c.id_categoria, c.nome_categoria
ORDER BY valor_em_estoque DESC;

-- ------------------------------------------------------------
-- 8) Os 5 livros mais caros da livraria
-- ------------------------------------------------------------
SELECT titulo, autor, preco
FROM Livros
ORDER BY preco DESC
LIMIT 5;

-- ------------------------------------------------------------
-- 9) Preço médio dos livros por categoria
-- ------------------------------------------------------------
SELECT c.nome_categoria,
       ROUND(AVG(l.preco), 2) AS preco_medio
FROM Livros AS l
INNER JOIN Categorias AS c
        ON c.id_categoria = l.id_categoria
GROUP BY c.id_categoria, c.nome_categoria
ORDER BY preco_medio DESC;

-- ------------------------------------------------------------
-- 10) Buscar livros pelo nome do autor (exemplo: Tolkien)
--     Troque o texto entre % % pelo autor que quiser.
-- ------------------------------------------------------------
SELECT titulo, autor, preco, estoque
FROM Livros
WHERE autor LIKE '%Tolkien%'
ORDER BY titulo ASC;

-- ------------------------------------------------------------
-- 11) Livros esgotando: estoque de 2 ou menos, com a
--     categoria, para montar a lista de reposição
-- ------------------------------------------------------------
SELECT l.titulo, l.autor, l.estoque, c.nome_categoria
FROM Livros AS l
LEFT JOIN Categorias AS c
       ON c.id_categoria = l.id_categoria
WHERE l.estoque <= 2
ORDER BY l.estoque ASC, l.titulo ASC;

-- ============================================================
-- Livraria Saber — banco de dados de uma livraria
-- Projeto escolar de banco de dados (MySQL)
-- Autor: Kauã Silva de Souza Levino
--
-- Como usar: importe este arquivo no MySQL (XAMPP/phpMyAdmin
-- ou HeidiSQL). Ele cria o banco, as tabelas e os dados de
-- exemplo. Pode ser executado de novo sem duplicar os dados
-- de exemplo (usa INSERT IGNORE nas categorias e nos livros
-- identificados pelo título + autor).
-- ============================================================

CREATE DATABASE IF NOT EXISTS LivrariaSaber
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE LivrariaSaber;

-- ------------------------------------------------------------
-- Categorias dos livros (Ficção, Tecnologia, Biografia...)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Categorias (
    id_categoria   INT          NOT NULL AUTO_INCREMENT,
    nome_categoria VARCHAR(50)  NOT NULL,
    descricao      VARCHAR(255) NULL,
    PRIMARY KEY (id_categoria),
    UNIQUE KEY uq_categorias_nome (nome_categoria)
) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Livros da livraria
-- Cada livro pertence a uma categoria (chave estrangeira).
-- Se uma categoria for apagada, os livros dela ficam sem
-- categoria (ON DELETE SET NULL) em vez de serem apagados;
-- se o id da categoria mudar, o livro acompanha (ON UPDATE
-- CASCADE).
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Livros (
    id_livro     INT           NOT NULL AUTO_INCREMENT,
    titulo       VARCHAR(100)  NOT NULL,
    autor        VARCHAR(100)  NOT NULL,
    preco        DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    estoque      INT           NOT NULL DEFAULT 0,
    id_categoria INT           NULL,
    criado_em    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_livro),
    UNIQUE KEY uq_livros_titulo_autor (titulo, autor),
    KEY idx_livros_categoria (id_categoria),
    CONSTRAINT chk_livros_preco   CHECK (preco >= 0),
    CONSTRAINT chk_livros_estoque CHECK (estoque >= 0),
    CONSTRAINT fk_livros_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES Categorias (id_categoria)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Dados de exemplo
-- As três primeiras categorias e os cinco primeiros livros
-- são os do projeto original; os demais foram adicionados
-- para as consultas de exemplo ficarem mais interessantes.
-- ------------------------------------------------------------
INSERT IGNORE INTO Categorias (nome_categoria, descricao) VALUES
    ('Ficção',    'Romances, fantasia e ficção científica'),
    ('Tecnologia','Programação, banco de dados e informática'),
    ('Biografia', 'Histórias de vida de pessoas reais'),
    ('História',  'História geral e do Brasil'),
    ('Infantil',  'Livros para crianças');

-- A categoria é buscada pelo nome, para funcionar mesmo se
-- os ids forem diferentes em um banco que já existia.
INSERT IGNORE INTO Livros (titulo, autor, preco, estoque, id_categoria)
SELECT v.titulo, v.autor, v.preco, v.estoque, c.id_categoria
FROM (
    -- Livros do projeto original
    SELECT 'O Guia do Mochileiro'      AS titulo, 'Douglas Adams'    AS autor,  42.00 AS preco, 10 AS estoque, 'Ficção'     AS categoria
    UNION ALL SELECT 'Clean Code',               'Robert Martin',    95.00,  5, 'Tecnologia'
    UNION ALL SELECT 'Steve Jobs',               'Walter Isaacson',  60.00,  3, 'Biografia'
    UNION ALL SELECT 'Duna',                     'Frank Herbert',    55.00, 12, 'Ficção'
    UNION ALL SELECT 'Banco de Dados Relacional','C.J. Date',       120.00,  2, 'Tecnologia'
    -- Livros adicionais de exemplo
    UNION ALL SELECT 'O Hobbit',                 'J.R.R. Tolkien',   49.90,  8, 'Ficção'
    UNION ALL SELECT '1984',                     'George Orwell',    39.90, 15, 'Ficção'
    UNION ALL SELECT 'Introdução a Algoritmos',  'Thomas Cormen',   189.90,  4, 'Tecnologia'
    UNION ALL SELECT 'Sapiens',                  'Yuval Noah Harari', 64.90, 7, 'História'
    UNION ALL SELECT 'O Pequeno Príncipe',       'Antoine de Saint-Exupéry', 29.90, 20, 'Infantil'
    UNION ALL SELECT 'Dom Casmurro',             'Machado de Assis', 34.90,  6, 'Ficção'
    UNION ALL SELECT 'A Garota do Lago',         'Charlie Donlea',   44.90,  1, 'Ficção'
) AS v
INNER JOIN Categorias AS c
        ON c.nome_categoria = v.categoria;

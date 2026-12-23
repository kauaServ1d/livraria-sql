# 📚 Livraria Saber — Banco de Dados

Projeto escolar de **banco de dados em MySQL**: modelagem e consultas de uma livraria, com categorias, livros, preços e controle de estoque.

Desenvolvido na disciplina de **Modelagem e Desenvolvimento de Banco de Dados**, do professor **Rafael Vainisckas Lapreza**, durante o curso **Técnico em Desenvolvimento de Sistemas**.

## 🗄️ Modelagem

O banco `LivrariaSaber` tem duas tabelas relacionadas:

### `Categorias`
| Coluna | Tipo | Descrição |
|---|---|---|
| `id_categoria` | `INT` (PK, auto-incremento) | Identificador da categoria |
| `nome_categoria` | `VARCHAR(50)` único | Nome (Ficção, Tecnologia, Biografia...) |
| `descricao` | `VARCHAR(255)` | Descrição opcional da categoria |

### `Livros`
| Coluna | Tipo | Descrição |
|---|---|---|
| `id_livro` | `INT` (PK, auto-incremento) | Identificador do livro |
| `titulo` | `VARCHAR(100)` | Título do livro |
| `autor` | `VARCHAR(100)` | Autor do livro |
| `preco` | `DECIMAL(10,2)` | Preço de venda (não pode ser negativo) |
| `estoque` | `INT` | Unidades em estoque (não pode ser negativo) |
| `id_categoria` | `INT` (FK) | Categoria do livro |
| `criado_em` | `TIMESTAMP` | Data/hora do cadastro |

### Relacionamento

- Uma **categoria** pode ter vários **livros** (1:N).
- Cada **livro** pertence a uma categoria, através da chave estrangeira `id_categoria`.
- Se uma categoria for apagada, os livros dela ficam **sem categoria** (`ON DELETE SET NULL`) em vez de serem apagados junto.
- O par **título + autor** é único, para não cadastrar o mesmo livro duas vezes.

## 📁 Arquivos

| Arquivo | O que faz |
|---|---|
| `database.sql` | Cria o banco, as tabelas e os dados de exemplo (5 categorias e 12 livros) |
| `consultas.sql` | Consultas de exemplo comentadas, da mais simples às com `JOIN` e agrupamento |

## ▶️ Como rodar

### No XAMPP (phpMyAdmin)
1. Abra o XAMPP e inicie o **MySQL**.
2. Abra o phpMyAdmin (`http://localhost/phpmyadmin`).
3. Vá em **Importar**, escolha o arquivo `database.sql` e clique em **Executar**.
4. Depois, na aba **SQL**, cole as consultas do `consultas.sql` para testar.

### No HeidiSQL
1. Conecte no seu servidor MySQL local.
2. Abra **Arquivo → Executar arquivo SQL** e selecione o `database.sql`.
3. Abra o `consultas.sql` e execute as consultas uma a uma.

> O `database.sql` pode ser importado de novo sem duplicar os dados de exemplo.

## 🔎 Exemplos de consultas

Livros com estoque baixo, para reposição:

```sql
SELECT titulo, autor, estoque
FROM Livros
WHERE estoque < 6
ORDER BY estoque ASC;
```

Livros com o nome da categoria (`JOIN`):

```sql
SELECT l.titulo, l.autor, c.nome_categoria
FROM Livros AS l
INNER JOIN Categorias AS c
        ON c.id_categoria = l.id_categoria
ORDER BY l.titulo ASC;
```

Valor total parado em estoque:

```sql
SELECT SUM(preco * estoque) AS valor_total_estoque
FROM Livros;
```

No arquivo `consultas.sql` tem mais: livros por categoria, preço médio por categoria, os 5 mais caros, busca por autor e lista de reposição.

## 🛠️ Tecnologias

- MySQL (InnoDB, `utf8mb4`)
- SQL: `CREATE TABLE`, chaves primárias e estrangeiras, `UNIQUE`, `CHECK`, `INSERT`, `SELECT`, `JOIN`, `GROUP BY`, funções de agregação (`COUNT`, `SUM`, `AVG`)

## 👤 Autor

**Kauã Silva de Souza Levino** — Técnico em Desenvolvimento de Sistemas

- GitHub: [github.com/kauaServ1d](https://github.com/kauaServ1d)
- LinkedIn: [linkedin.com/in/kauã-silva-de-souza-levino-679a1b322](https://www.linkedin.com/in/kauã-silva-de-souza-levino-679a1b322)

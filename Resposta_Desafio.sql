EXEC sp_help 'dbo.Filmes';

SELECT * FROM Atores

SELECT * FROM ElencoFilme

SELECT * FROM Filmes

SELECT * FROM FilmesGenero

SELECT * FROM Generos

-- 1 - Buscar o nome e ano dos filmes

SELECT
Nome,
Ano
FROM Filmes

-- 2 - Buscar o nome e ano dos filmes, ordenados por ordem crescente pelo ano

SELECT
Nome,
Ano
FROM Filmes
ORDER BY Ano ASC

-- 3 - Buscar pelo filme de volta para o futuro, trazendo o nome, ano e a duração

SELECT
Nome,
Ano,
Duracao
FROM Filmes
WHERE Nome = 'De Volta para o Futuro'

-- 4 - Buscar os filmes lançados em 1997

SELECT * FROM Filmes
WHERE Ano = 1997

-- 5 - Buscar os filmes lançados APÓS o ano 2000

SELECT * FROM Filmes
WHERE Ano > 2000

-- 6 - Buscar os filmes com a duracao maior que 100 e menor que 150, ordenando pela duracao em ordem crescente

SELECT * FROM Filmes
WHERE Duracao > 100 AND Duracao < 150 
ORDER BY Duracao ASC

-- 7 - Buscar a quantidade de filmes lançadas no ano, agrupando por ano, ordenando pela quantidade em ordem decrescente

SELECT Ano, COUNT(*) As Quantidade FROM Filmes
GROUP BY Ano 
ORDER BY Quantidade DESC

-- 8 - Buscar os Atores do gênero masculino, retornando o PrimeiroNome, UltimoNome

SELECT PrimeiroNome, UltimoNome, Genero FROM Atores
WHERE Genero = 'M'

-- 9 - Buscar os Atores do gênero feminino, retornando o PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome

SELECT PrimeiroNome, UltimoNome, Genero FROM Atores
WHERE Genero = 'F'
ORDER BY PrimeiroNome ASC

-- 10 - Buscar o nome do filme e o gênero

SELECT 
F.Nome AS Filmes, -- após o AS será o novo nome dado para a coluna
G.Genero AS Gêneros -- após o AS será o novo nome dado para a coluna
FROM Filmes F --criado alias F
INNER JOIN FilmesGenero FG ON F.Id = FG.IdFilme -- Criado alias FG
INNER JOIN Generos G ON FG.IdGenero = G.Id -- Criado alias G

-- 11 - Buscar o nome do filme e o gênero do tipo "Mistério"

SELECT 
F.Nome AS Filmes, -- após o AS será o novo nome dado para a coluna
G.Genero AS Gêneros -- após o AS será o novo nome dado para a coluna
FROM Filmes F --criado alias F
INNER JOIN FilmesGenero FG ON F.Id = FG.IdFilme -- Criado alias FG
INNER JOIN Generos G ON FG.IdGenero = G.Id -- Criado alias G
WHERE G.Genero = 'Mistério'

-- 12 - Buscar o nome do filme e os atores, trazendo o PrimeiroNome, UltimoNome e seu Papel
SELECT
F.Nome AS Filmes,
A.PrimeiroNome AS Nome,
A.UltimoNome AS Sobrenome,
EF.Papel AS Papel
FROM Filmes F
INNER JOIN ElencoFilme EF ON F.Id = EF.IdFilme
INNER JOIN Atores A ON EF.IdAtor = A.Id

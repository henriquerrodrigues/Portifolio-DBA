/*
Autor: Henrique Rodrigues
Data: 2026-12-09
Descrição: Descrição do que o script faz.
Versão: 1.0
Histórico:
1.0 - Exercício sobre UPDATE
*/


USE ExerciciosBD
go


/*Escreva e execute uma instrução UPDATE que altere o conteúdo da coluna Telefone para “(54) 4560-9987” na tabela 
“Cliente”, mas somente para a linha que contenha ClienteID igual a 4. Em seguida execute uma instrução SELECT para retornar 
todas as colunas da tabela “Cliente”, mas somente a linha do ClienteID igual a 4.*/

SELECT * 
FROM Cliente
WHERE ClienteID = 4

UPDATE Cliente 
SET Telefone = '(54) 4560-9987'
WHERE ClienteID = 4


/* Adicione uma nova coluna a tabela Cliente de nome Pais, utilize o comando abaixo: 
ALTER TABLE CLIENTE ADD Pais varchar(100) null 
Para atualizar o Cache em memória do SQL Server Management Studio com a nova estrutura da tabela Cliente, refresh no edit/intellisense.*/

ALTER TABLE CLIENTE ADD Pais varchar(100) null 

/*Em seguida, escreva e execute uma instrução UPDATE que alimente a nova coluna Pais com “Brasil”, somente para as 
linhas que contenham algum DDD (xx) na coluna Telefone. Utilize a cláusula OUTPUT do UPDATE para retornar as linhas 
alteradas, mostrando o valor anterior e novo da coluna Pais, como na imagem abaixo. */

SELECT * 
FROM Cliente
WHERE Telefone like '(%'

UPDATE Cliente
SET Pais = 'Brasil'
WHERE Telefone like '(%'

/*Escreva e execute uma instrução UPDATE que altere o conteúdo da coluna Pais para “EUA”, para o restante das linhas que 
estão sem valor, isto é, NULL. */

SELECT *
FROM Cliente
WHERE Pais is null

UPDATE Cliente
SET Pais = 'USA'
WHERE Pais is null


/* Escreva e execute uma instrução SELECT na tabela “Cliente” que retorne a quantidade de linhas com cada valor na coluna 
Pais.*/

SELECT Pais as Pais,
COUNT (*) as Qtd_Linhas
FROM Cliente
GROUP BY PAIS
ORDER BY Pais

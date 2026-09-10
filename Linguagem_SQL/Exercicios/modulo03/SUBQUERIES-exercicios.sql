/*
Autor: Henrique Rodrigues
Data: 2026-09-10
Descrição: exercícios fazendo uso de subconsultas
Versão: 1.0
Histórico:
1.0 - exercícios-subconsultas
*/

USE AdventureWorks2012

/*Escreva e execute uma instrução SELECT que retorne as colunas ProductID, Name e ListPrice da tabela 
“Production.Product”.  Acrescente ao resultado uma coluna contendo a diferença do preço do produto da média do preço de 
todos os produtos, chame essa coluna de ListPrice_AVG.  Retorne apenas os produtos que tenham preço (ListPrice) maior que 
200.*/

SELECT p.ProductID,
p.[Name], 
p.ListPrice,
p.ListPrice - (SELECT AVG(ListPrice) FROM Production.Product) AS ListPrice_AVG
FROM Production.Product p
WHERE ListPrice > 200

/*Altere a instrução SELECT do item 3 acrescentando a diferença entre o preço do produto e o desvio padrão (função STDEV) 
do preço de todos os produtos. */

SELECT p.ProductID,
p.[Name], 
p.ListPrice, 
(SELECT AVG(ListPrice) FROM Production.Product) AS ListPrice_AVG,
ListPrice - (SELECT STDEV(ListPrice) FROM Production.Product) AS ListPrice_STDEV
FROM Production.Product p
WHERE ListPrice > 200

/* A consulta vai calcular o percentual do total de vendas de cada 
vendedor no ano de 2012.*/

/* Primeiro elabore uma consulta na tabela “Sales.SalesOrderHeader” com o somatório de todas as vendas (coluna TotalDue) 
no ano de 2012 (coluna OrderDate). Executando você terá como resultado 37675700.312.*/

SELECT SUM(TotalDue) AS TotalDue_2012
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '20120101' and OrderDate < '20130101'

/*Desenvolva uma consulta com INNER JOIIN entre as tabelas “Sales.SalesOrderHeader” (coluna para JOIN SalesPersonID) e 
“Person.Person” (coluna para JOIN BusinessEntityID), e agrupe as linhas utilizando a concatenação de FirstName, 
MiddleName e LastName, retorne esta concatenação com o nome de SalesPerson. Filtre as linhas a partir da coluna TotalDue 
da tabela “Sales.SalesOrderHeader” para retornar apenas dados de 2012.*/

SELECT 
p.FirstName + ISNULL(' ' + p.MiddleName, '') + ' ' + p.LastName AS SalesPerson,
SUM(s.TotalDue) AS TotalDue
FROM Sales.SalesOrderHeader s
JOIN Person.Person p ON p.BusinessEntityID = s.SalesPersonID
WHERE OrderDate >= '20120101' AND OrderDate < '20130101'
GROUP BY p.FirstName + ISNULL(' ' + p.MiddleName, '') + ' ' + p.LastName

/* utilize a consulta do item 5.2, acrescentando a consulta do item 5.1 como uma Sunconsulta para calcular o percentual do 
total das vendas de 2012. Para obter o percentual, divida o valor de TotalDue pelo resultado da Subconsulta e depois 
multiplique por 100, atribua o nome a coluna de [TotalDue_%].  Ordene o resultado pela coluna [TotalDue_%] na 
descendente, seu resultado ficará igual a imagem abaixo.*/

SELECT 
p.FirstName + ISNULL(' ' + p.MiddleName, '') + ' ' + p.LastName AS SalesPerson,
SUM(s.TotalDue) AS TotalDue,
(sum(s.TotalDue) / (SELECT SUM(TotalDue) AS TotalDue_2012
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '20120101' AND OrderDate < '20130101') * 100) AS [TotalDue_%]
FROM Sales.SalesOrderHeader s
JOIN Person.Person p ON p.BusinessEntityID = s.SalesPersonID
WHERE OrderDate >= '20120101' AND OrderDate < '20130101'
GROUP BY p.FirstName + ISNULL(' ' + p.MiddleName, '') + ' ' + p.LastName
ORDER BY [TotalDue_%] DESC

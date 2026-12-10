/*
Autor: Henrique Rodrigues
Data: 2026-12-09
Descrição: Descrição do que o script faz.
Versão: 1.0
Histórico:
1.0 - Exercícios utilizando INSERT
*/


USE ExerciciosBD

CREATE TABLE Cliente ( 
ClienteID int not null identity primary key,  
Nome varchar(50) null,  
Telefone varchar(30) null)


/*Escreva e execute uma instrução que inclua uma nova linha na tabela Cliente contendo na coluna Nome “Anderson Silva” e 
na coluna Telefone “(21) 2238-4432”. Execute um comando SELECT em seguida para verificar o conteúdo da tabela, seu 
resultado será igual a imagem abaixo*/

INSERT INTO Cliente
VALUES ('Anderson Silva', '(21) 2238-4432')

/*Escreva e execute uma instrução que inclua de uma vez três linhas na tabela Cliente, utilizando os dados abaixo*/

INSERT INTO Cliente
VALUES ('Anderson Silva', '(21) 2238-4432'),
	   ('Luana Carvalho', '(11) 3556-6698'),
	   ('Luciano Melo', '(71) 4885-2213')

/*Escreva uma instrução INSERT que inclua uma linha na tabela Cliente contendo na coluna Nome “André Cunha” e na coluna 
Telefone “(82) 3876-2123”. Faça com que o comando INSERT retorne o valor gerado na primeira coluna ClienteID, utilizando a 
cláusula OUTPUT. 
*/

INSERT INTO Cliente
OUTPUT INSERTED.ClienteID
VALUES ('André Cunha', '(82) 3876-2123')



USE AdventureWorks


/*Primeiro desenvolva um comando SELECT que retorne a concatenação das colunas FirstName e LastName da tabela 
“Person.Person” (atribua o nome Nome a coluna no resultado) e a coluna PhoneNumber da tabela “Person.PersonPhone” 
(atribua o nome Telefone a coluna no resultado).  */

SELECT p.FirstName + isnull(' ' + p.LastName, '') AS Nome,
t.PhoneNumber as Telefone
FROM Person.Person p
JOIN Person.PersonPhone t on t.BusinessEntityID = p.BusinessEntityID
WHERE p.PersonType = 'GC'
ORDER BY Nome

/* Utilize a consulta para alimentar a tabela Cliente com todas as linhas que a consulta do item retornar.  Em 
seguida execute um comando SELECT que retorne a quantidade total de linhas da tabela Cliente. Seu resultado ficará igual a 
imagem abaixo.*/

use ExerciciosBD

INSERT INTO Cliente (Nome, Telefone)
SELECT p.FirstName + isnull(' ' + p.LastName, '') AS Nome,
t.PhoneNumber as Telefone
FROM AdventureWorks.Person.Person p
JOIN AdventureWorks.Person.PersonPhone t on t.BusinessEntityID = p.BusinessEntityID
WHERE p.PersonType = 'GC'
ORDER BY Nome

select COUNT (*)
from Cliente
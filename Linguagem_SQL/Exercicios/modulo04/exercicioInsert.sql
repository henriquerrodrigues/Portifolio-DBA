/*
Autor: Henrique Rodrigues
Data: 2026-11-06
Descrição: exercícios utilizando INSERT
Versão: 1.0
Histórico:
1.0 - Criação do script
*/

USE ExerciciosBD
GO

CREATE TABLE Cliente ( 
ClienteID int not null identity primary key,  
Nome varchar(50) null,  
Telefone varchar(30) null) 

/*4. Escreva e execute uma instrução que inclua uma nova linha na tabela Cliente contendo na coluna Nome “Anderson Silva” e 
na coluna Telefone “(21) 2238-4432”. */

INSERT INTO Cliente
OUTPUT inserted.*
VALUES('Anderson Silva', '(21) 2238-4432')

/*5. Escreva e execute uma instrução que inclua de uma vez três linhas na tabela Cliente, utilizando os dados abaixo: 
*/

INSERT INTO Cliente
OUTPUT inserted.*
VALUES('Paula Souza', '(21) 3845-6635'),
	   ('Luana Carvalho', '(11) 3556-6698'),
	   ('Luciano Melo', '(71) 4885-2213')


/* Escreva uma instrução INSERT que inclua uma linha na tabela Cliente contendo na coluna Nome “André Cunha” e na coluna 
Telefone “(82) 3876-2123”. Faça com que o comando INSERT retorne o valor gerado na primeira coluna ClienteID, utilizando a 
cláusula OUTPUT.*/

INSERT INTO Cliente
OUTPUT inserted.ClienteID
VALUES('André Cunha', '(82) 3876-2123')


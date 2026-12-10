/*
Autor: Henrique Rodrigues
Data: 2026-12-10
Descrição: Exercícios sobre MERGE e DELETE
Versão: 1.0
Histórico:
1.0 - Criação do script
*/

--DELETE

/* Escreva e execute uma instrução DELETE para excluir todos os Clientes (tabela “Cliente”) com DDD igual a “(21)”, duas linhas 
serão excluídas.*/

SELECT * 
FROM Cliente
WHERE Telefone like '(21%'

DELETE FROM Cliente
WHERE Telefone like '(21%' 

/* Escreva e execute uma instrução DELETE para excluir todos os Clientes (tabela “Cliente”) com valor iniciando com “Amy” na 
coluna Nome.  Utilize a cláusula OUTPUT para retornar as linhas excluídas, o seu resultado será igual a imagem abaixo. */

SELECT * 
FROM Cliente
WHERE Nome like 'Amy%'

DELETE 
FROM Cliente
WHERE Nome like 'Amy%'

--MERGE


/*Escreva e execute duas instruções SELECT, uma retornando todas as colunas e linhas da tabela “Itens_Origem” e a outra 
retornando todas as colunas e linhas da tabela “Itens_Destino”.  Ordene ambas as consultas pela coluna ItensID, compare os 
resultados identificando as diferenças entre as tabelas. */

SELECT *
FROM Itens_Origem

SELECT * 
FROM Itens_Destino

-- não existem dois itens; microfone usb tem valores diferentes

/*Escreva e execute uma instrução MERGE para atualizar a tabela “Itens_Destino”, de modo que ela fique idêntica a tabela 
“Itens_Origem”.  A chave de comparação entre as tabelas é a coluna ItensID.  Utilize a cláusula OUTPUT para retornar as 
alterações, identificando as operações com “$action”, seu resultado ficará igual a imagem abaixo.*/

MERGE Itens_Destino D
USING Itens_Origem O
ON O.ItensID = D.ItensID
WHEN MATCHED AND (O.ItensID <> D.ItensID or O.Descricao <> D.Descricao or  O.Valor_Unitario <> D.Valor_Unitario) THEN 
	UPDATE SET D.ItensID = O.ItensID, D.Descricao = O.Descricao, D.Valor_Unitario = O.Valor_Unitario
WHEN NOT MATCHED BY TARGET THEN
	INSERT (ItensID, Descricao, Valor_Unitario)
	VALUES (O.ItensID, O.Descricao, O.Valor_Unitario)
WHEN  NOT MATCHED BY SOURCE THEN DELETE
OUTPUT $action as Comando, deleted.ItensID as ItemAntes, inserted.ItensID as ItemAtt, deleted.Descricao as DescricaoAntes, inserted.Descricao as DescricaoAtt, deleted.Valor_unitario as ValorAntes,inserted.Valor_Unitario as ValorAtt;

create database Estoque;
use Estoque;
create table vendas(
id_venda integer,
produto varchar (50),
quantidade integer,
preco double
);

insert into vendas (id_venda, produto, quantidade, preco)
values (1, 'Produto A', 10, 19.99), (2, 'Produto B', 5, 29.99), (3, 'Produto A', 8, 19.99),
	   (4, 'Produto C', 15, 39.99), (5, 'Produto B', 12, 29.99), (6, 'Produto C', 7, 39.99);

select *from vendas;

#count
select count(*) as total_vendas from vendas;
#avg
select avg(preco) as preco_medio from vendas;
#min
select min(preco) as menor_preco from vendas;
#max
select max(preco) as maior_preco from vendas;
#group by
select produto, count(*) as total_vendas from vendas group by produto;
#group by + sum
select produto, sum(quantidade) as total_produtos_vendidos from vendas group by produto;
#group by +avg
select produto, AVG(preco) as preco_medio from vendas group by produto;
#group by + min
select produto, min(preco) as menor_valor from vendas group by produto;
#group by + max
select produto, max(preco) as maior_preco from vendas group by produto;

#group by + having
select produto, sum(quantidade) as total_quantidade 
from vendas 
group by produto 
having total_quantidade > 18;

#order by
select * from vendas order by preco asc;
select * from vendas order by preco desc;
#limit
select * from vendas limit 3;
#sub consulta
select produto, preco,
	(select max(preco) from vendas) as maior_preco
from vendas;

select produto, preco
where preco > (select avg (preco) from vendas);



#ATIVIDADE 1

create database bt_ativ_funcao;
use bt_ativ_funcao;
create table funcionario(
codfunc integer,
nomefunc varchar (60),
sexofunc varchar (2),
bairrofunc varchar (60),
salfunc double,
setorfunc varchar (60)
);

insert into funcionario (codfunc, nomefunc, sexofunc, bairrofunc, salfunc, setorfunc)
	values (1, 'Larissa Menezes', 'F', 'Jabaquara', 1200.00, 'Marketing'),
           (2, 'Selma Nunes', 'F', 'Grajaú', 3800.00, 'Vendas'),
		   (3, 'Leandro Henrique', 'M', 'Socorro', 2950.00, 'RH'), 
           (4, 'Amélia Jeremias', 'F', 'Socorro', 4200.00, 'Marketing'),
           (5, 'Cláudio Jorge Silva', 'M', 'Jabaquara', 1480.00, 'Vendas'),
           (6, 'Luciano Souza', 'M', 'Pedreira', 1000.00, 'Vendas'),
           (7, 'Gabriela Santos Nunes', 'F', 'Jurubatuba', 4150.00, ''),
           (8, 'Rafaela Vieira Jr', 'F', 'Jabaquara', 700.00, 'Marketing'),
           (9, 'Suzana Crispim', 'F', 'Grajaú', 5600.00, 'Produção'), 
           (10, 'Sabrina Oliveira Castro', 'F', 'Pedreira', 2900.00, 'Marketing'),
           (11, 'Jarbas Silva Nunes', 'M', 'Jurubatuba', 5300.00, 'Produção'), 
           (12, 'Ralf Borges', 'M', 'Jabaquara', 1600.00, 'Marketing');
           
select * from funcionario;

#CONTINUAÇÃO

#soma dos salarios de todos os funcionarios
select sum(salfunc) as total_salario from funcionario;

#quantidade de funcionarios em marketing
select count(setorfunc) from funcionario where setorfunc = 'marketing';

#media dos salarios dos funcionarios por departamento, ordenado pla media (decrescente)
select setorfunc, 
       avg(salfunc) as mediasal 
from funcionario 
group by setorfunc
order by mediasal desc;

#quantidade de funcionarios que ganham menos de 3k e que mora no bairro socorro
SELECT salfunc
FROM funcionario
WHERE salfunc < 3000
  AND bairrofunc = 'Socorro';
  
#setor que possui mais de 3 func (mostrar setor e func)
select setorfunc,
	   count(*) as qtfunc
from funcionario
group by setorfunc
having count(*) > 3;
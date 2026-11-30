--Liste o nome, o RA, o e-mail e a data de nascimento dos alunos.
SELECT nome,ra,email,data_nasc FROM aluno;

--Liste o id, o nome e a descrição dos cursos pertencentes aos
--departamentos 2 ou 3.

SELECT id,nome,descricao FROM curso
WHERE id_dep IN (2,3);

--Liste o nome, data de nascimento, sexo e situação dos alunos do sexo
--feminino que que nasceram entre 2001 e 2002 e que estão na situação
--Cursando ou Formado.

SELECT nome,data_nasc,sexo,situacao FROM aluno
WHERE sexo = 'Feminino'
  AND data_nasc BETWEEN '01-01-2001' AND '31-12-2002'
  AND situacao IN('Matriculasdo','Formado');


--Liste o RA, nome, id do curso, ano e semestre de ingresso dos alunos
--com ano de ingresso maior ou igual ao primeiro semestre de 2002 e
--que estejam no curso 1 ou 3. Ordene por curso, seguido de ano e
--semestre de ingresso decrescentemente.

SELECT ra,nome,id_curso,ano,semestre_ingresso FROM aluno
WHERE (ano_ingresso > 2002 OR (ano_ingresso = 2002 AND semestre_ingresso >= 1))
  AND curso_id IN (1,3)
ORDER BY id_curso ASC, ano_ingresso DESC, semestre_ingresso DESC;

--Liste os nomes e RAs dos alunos que estão sem e-mails cadastrados.

SELECT nome, ra FROM aluno
WHERE email IS NULL;

--Liste os nomes e e-mails dos alunos cujos nomes começam com ‘Ca’ e
--que possuem e-mails cadastrados.

SELECT nome,email FROM aluno
WHERE nome LIKE 'Ca%'
  AND email IS NOT NULL;

--Liste os nomes dos alunos que tenham ‘li’ como o terceiro e quarto
--caracteres de seu nome ou que a penúltima letra do nome seja ‘r’.

SELECT mome FROM aluno
WHERE nome LIKE '__li%'
  OR nome LIKE '%r_';

--Exiba o tamanho do nome, os 5 primeiros caracteres do nome, o
--número de créditos e o id do departamento das disciplinas que
--tenham entre 60 e 80 créditos e que pertençam aos departamentos 2
--ou 3;

SELECT LENGTH(nome) AS tamanho_nome, SUBSTRING(nome(1,5)) AS primeira_5_letras , num_credito, , id_departamento
FROM disciplionas
WHERE creditos BETWEEN 60 AND 80
  AND id_dep IN (2,3);


--oncatene a sigla da disciplina com o seu nome, separando por um
--hífen. Chame a coluna de Sigla_Nome (Ex: “CAL1 – Cálculo 1”)


SELECT CONCAT(UPPER(sigla_disciplina), ' - ', nome_disciplina) AS sigla_nome FROM disciplina;


--Liste todas as colunas dos departamentos. Para os departamentos que
--não possuírem professor responsável, exiba “0” ao invés de nulo na
--coluna referente ao responsável.

SELECT  id,nome,COALESCE(id_prof,0) FROM departamento;



--Exiba o id do departamento, nome, salário e salário com aumento de
--30% (exibido como inteiro) para cada professor. Apelide a coluna de
--“Salário Reajustado” e ordene os resultados por departamento e, em
--seguida, por salário decrescentemente;

SELECT id_departamento,nome,salario, CAST(salario*1.3 AS INTEGER) AS salario_reajuste FROM professor
ORDER BY id_departamento, salario DESC;

--Liste a sigla, nome, créditos e o número de aulas relativos das
--disciplinas. O número de aulas deve ser calculado conforme a tabela a
--seguir e, caso não se enquadre em nada, o número de aulas deve ser 0.

SELECT sigla_disciplina, nome, creditos,
  CASE 
    WHEN creditos = 40  THEN 2
    WHEN creditos = 50  THEN 3
    WHEN creditos = 60  THEN 4
    WHEN creditos = 100 THEN 5
    ELSE 0
  END AS num_aulas
FROM disciplina;


--Liste a quantidade de professores que nasceram antes de 01/01/1980.

SELECT COUNT(*)
FROM professor
WHERE data_nasc < '01-01-1980';


-- Liste a quantidade de alunos de cada sexo.

SELECT sexo, COUNT(*)
FROM aluno
GROUP BY sexo;

--Liste o id da turma, a maior e a menor média de notas para cada
--turma. Ordene os resultados por id de turma.

SELECT id_turma, MAX(nota) AS maior_nota, MIN(nota) AS menor_nota
FROM matricula
ORDER BY id_turma
GROUP BY id_turma;

--Liste o ano de ingresso, o sexo, além da maior e da menor data de
--nascimento dos alunos de cada sexo por ano de ingresso. Ordene os
--resultados por ano de ingresso e, em seguida, por sexo.

SELECT ano_ingresso, sexo, MAX(data_nasc) AS maior_data_nasc, MIN(data_nasc) AS menor_data_nasc
FROM aluno
GROUP BY ano_ingresso,sexo
ORDER BY ano_ingresso,sexo;


--Liste o id do departamento e a soma salarial dos professores dos
--departamentos 1 ou 2. Ordene os resultados por ordem decrescente
--de folha salarial de departamento.

SELECT id_departamento, SUM(salario) as soma_salario
FROM professor
WHERE id_departamento IN (1,2)
GROUP BY id_departamento
ORDER BY soma_salario DESC;

--Liste a média de frequência de cada turma considerando apenas as
--turmas que possuem uma média de frequência maior ou igual a 80.0.
--Ordene os resultados por média de frequência decrescentemente.

SELECT id_turma,AVG(frequencia) AS media_frequencia
FROM mstricula
GROUP BY id_turma
HAVING AVG(frequencia) > 80.0
ORDER BY media_frequencia DESC;


--Lista o id do curso e a quantidade de alunos em situação Cursando de
--cada curso. Considere apenas os cursos com menos de 15 alunos.

SELECT id_curso, COUNT(*) as qtd_cursando
FROM aluno 
WHERE situacao = 'Cursando'
GROUP BY id_curso
HAVING COUNT(*) < 15;

--Liste o id do professor e a média de idade de seus dependentes.
--Deixe na listagem apenas os professores cuja média de idade de seus
--dependentes seja maior que 18. Ordene os resultados por média de
--idade. 

SELECT id_prof, AVG(idade_dependente) AS media_idade_dependente
FROM dependentes
GROUP BY id_prof
HAVING AVG(idade_dependente) > 18
ORDER BY media_idade_dependente ASC;

                                        











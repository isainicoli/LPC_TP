/*Trabalho Prático - Lógica para computação.
Alunos:
    Amanda Steglich de Oliveira
    Francesco da Rocha Lui
    Isadora Ivaniski Nicoli
    Luane Piloneto Dal Mora 
*/

/*PARTE 1:
Modele os seguintes predicados na sua base de conhecimento Prolog:

professor(Nome, Departamento, Titulacao): Define os professores da instituicao,
indicando seu nome, departamento e titulao*/
% professor(Nome, Departamento, Titulacao) 

professor(anderson, eco, doutor).
professor(soraia, cc, doutor).
professor(isabel, matematica, mestre).
professor(henry, cc, doutor).
professor(agustini, cc, doutor).
professor(otavio, cdia, mestre).

/*estudante(Nome, Curso, AnoIngresso): Define os estudantes cadastrados, especificando seu nome, curso e ano de ingresso.*/
% estudante(Nome, Curso, AnoIngresso)

estudante(amanda, cc, 2026/1).
estudante(isadora, cc, 2026/1).
estudante(catatau, ee, 2022/2).
estudante(francesco, eco, 2026/1).
estudante(luane, cdia, 2026/1).
estudante(miguel, cc, 2026/1).

/*cursa(Estudante, Disciplina, Semestre): Relaciona o estudante a disciplina cursada em um determinado semestre.*/
% cursa(Estudante, Disciplina, Semestre)

cursa(isadora, logica, segundo).
cursa(isadora, poo, segundo).
cursa(amanda, logica, segundo).
cursa(amanda, alest_i, segundo).
cursa(catatau, circuitos_i, terceiro).
cursa(francesco, poo_eco, segundo).
cursa(francesco, fsd, segundo).
cursa(luane, pod, segundo).
cursa(luane, calc_ii, segundo).
cursa(miguel, fsd, terceiro).

/* orienta(Professor, Estudante): Representa a relacao de orientacao academica
(TCC, Mestrado ou Doutorado) entre um professor e um estudante.*/
% orienta(Professor, Estudante)

orienta(agustini, isadora).
orienta(anderson, francesco).
orienta(henry, catatau).
orienta(isabel, luane).
orienta(soraia, amanda).


/*PARTE 2:
Implemente as seguintes regras utilizando recursao e corte (!) quando necessario para
evitar loops infinitos:

colega_turma(X, Y): Dois estudantes X e Y sao colegas se cursaram pelo menos
uma disciplina no mesmo semestre (com X != Y ). */

/*Em leitura seria algo como: é colega de turma se X é estudante e Y é estudante, e X é diferente de Y e da disciplina que
X cursa, verifique se Y também tem*/
% colega_turma(X, Y)

colega_turma(X, Y) :-
    estudante(X, _, _),
    estudante(Y, _, _),
    dif(X, Y),
    cursa(X, D, S),
    cursa(Y, D, S).


/*ancestral_academico(Professor, Estudante): Define a arvore academica de orientacao. Um professor e ancestral academico
de um estudante se ele o orientou diretamente ou se orientou alguem que e ancestral academico desse estudante.*/
/*A lógica seria: Prof é ancestral acadêmico de um estudante se ele orientar estudante diretamente, ou se orienta X que orienta o estudante.*/
% ancestral_academico(Professor, Estudante)

% Caso 1: orientação direta.
ancestral_academico(P, E) :-
    orienta(P, E),
    !.

% Caso 2: orientação indireta.
ancestral_academico(P, E) :-
    orienta(P, X),
    ancestral_academico(X, E).
  

/*rede_colaboracao(X, Y, Grau): Determina a distancia academica minima (Grau)
entre duas pessoas (estudantes ou professores). Considere que ha uma conexao
direta se houver relacao de orientacao ou se forem colegas de turma.*/
% rede_colaboracao(X, Y, Grau)

% Verifica se duas pessoas possuem conexão.
conexao(X, Y) :-
    orienta(X, Y).
conexao(X, Y) :-
    orienta(Y, X).
conexao(X, Y) :-
    colega_turma(X, Y).

% Busca o menor grau de colaboração.
rede_colaboracao(X, Y, Grau) :-
    X \= Y,
    busca_grau(X, Y, 1, Grau).

% Retorna o grau se encontrar um caminho.
busca_grau(X, Y, GrauAtual, Grau) :-
    caminho(X, Y, GrauAtual),
    !,
    Grau = GrauAtual.

% Se não encontrar, aumenta o grau e tenta novamente.
busca_grau(X, Y, GrauAtual, Grau) :-
    GrauAtual < 20,
    NovoGrau is GrauAtual + 1,
    busca_grau(X, Y, NovoGrau, Grau).

% Verifica se existe conexão direta.
caminho(X, Y, 1) :-
    conexao(X, Y).

% Procura conexões indiretas.
caminho(X, Y, Grau) :-
    Grau > 1,
    conexao(X, Z),
    NovoGrau is Grau - 1,
    caminho(Z, Y, NovoGrau).

/*PARTE 3:
Escreva regras para consultas complexas que respondam as seguintes perguntas (e inclua
os exemplos de consultas no codigo):
academico_isolado(P): Identifica professores que nao possuem nenhum orientando
direto nem indireto. */
% academico_isolado(P)


/*conflito_horario(E1, E2, D): Verifica se dois estudantes E1 e E2 cursam a mesma
disciplina D no mesmo semestre, mas possuem orientadores de departamentos diferentes*/
% conflito_horario(E1, E2, D)


/*PARTE 4:
Implemente o predicado formar_banca(Estudante, Professor1, Professor2) que seleciona dois professores distintos para a banca de um estudante,
obedecendo as seguintes restricoes logicas:
Nenhum dos professores pode ser o orientador direto do estudante.
Pelo menos um dos professores da banca deve pertencer ao mesmo departamento
do curso do estudante.
Os dois professores nao podem ter uma relacao direta de orientacao entre si.*/
% formar_banca(E1, P1, P2)


/*TESTES DE CONSULTAS: */
/*PARTE 2:*/
colega_turma(isadora, amanda).
colega_turma(francesco, miguel).
colega_turma(luane, catatau).

ancestral_academico(anderson, isadora).
ancestral_academico(henry, luane).
ancestral_academico(isabel, luane).

rede_colaboracao(francesco, anderson, Grau).
rede_colaboracao(luane, amanda, Grau).
rede_colaboracao(soraia, agustini, Grau).

/*PARTE 3:*/
academico_isolado(agustini).
academico_isolado(otavio).
academico_isolado(soraia).

conflito_horario(luane, amanda, logica).
conflito_horario(francesco, miguel, poo_eco).
conflito_horario(isadora, catatau, circuitos_i).


/*PARTE 4:*/
formar_banca(francesco, anderson, agustini).
formar_banca(isadora, isabel, soraia).
formar_banca(luane, henry, otavio).

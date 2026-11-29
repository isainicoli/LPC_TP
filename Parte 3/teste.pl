
/*Trabalho Prático - Lógica para computação.
Alunos:
    Amanda Steglich de Oliveira
    Francesco da Rocha Lui
    Isadora Ivaniski Nicoli
    Luane Piloneto Dal Mora
*/

/*PARTE 1:
Modelo dos predicados na base de conhecimento Prolog
*/

/* professor(Nome, Departamento, Titulacao) */

professor(anderson, eco, doutor).
professor(soraia, cc, doutor).
professor(isabel, matematica, mestre).
professor(henry, cc, doutor).
professor(agustini, cc, doutor).
professor(otavio, cdia, mestre).

/* estudante(Nome, Curso, AnoIngresso) */

estudante(amanda, cc, 2026/1).
estudante(isadora, cc, 2026/1).
estudante(catatau, ee, 2022/2).
estudante(francesco, eco, 2026/1).
estudante(luane, cdia, 2026/1).
estudante(miguel, cc, 2026/1).

/* cursa(Estudante, Disciplina, Semestre) */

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

/* orienta(Professor, Estudante) */

orienta(agustini, isadora).
orienta(anderson, francesco).
orienta(henry, catatau).
orienta(isabel, luane).
orienta(soraia, amanda).


/*PARTE 2:
*/

/* colega_turma(X, Y): Define se dois estudantes diferentes cursam
uma mesma disciplina no mesmo semestre */

% colega_turma(X, Y)

colega_turma(X, Y) :-
    estudante(X, _, _),
    estudante(Y, _, _),
    dif(X, Y),
    cursa(X, D, S),
    cursa(Y, D, S).


/* ancestral_academico(Professor, Estudante): Define a arvore academica
de orientacao. Um professor e ancestral academico de um estudante
se ele o orientou diretamente ou se orientou alguem que e ancestral
academico desse estudante. */

% ancestral_academico(Professor, Estudante)

% Caso 1: orientacao direta
ancestral_academico(P, E) :-
    orienta(P, E),            % Verifica se P orientou E diretamente
    !.

% Caso 2: orientacao indireta
ancestral_academico(P, E) :-
    orienta(P, X),            % Verifica se P orientou outra pessoa X
    ancestral_academico(X, E). % Verifica se X e ancestral de E


/* rede_colaboracao(X, Y, Grau): Determina a distancia academica minima
(Grau) entre duas pessoas (estudantes ou professores). Considere que ha
uma conexao direta se houver relacao de orientacao ou se forem colegas
de turma. */

% conexao(X, Y)

conexao(X, Y) :-
    orienta(X, Y).

conexao(X, Y) :-
    orienta(Y, X).

conexao(X, Y) :-
    colega_turma(X, Y).

% Busca o menor grau de colaboracao
rede_colaboracao(X, Y, Grau) :-
    X \= Y,
    busca_grau(X, Y, 1, Grau).

% Retorna o grau se encontrar um caminho
busca_grau(X, Y, GrauAtual, Grau) :-
    caminho(X, Y, GrauAtual),
    !,
    Grau = GrauAtual.

% Se nao encontrar, aumenta o grau e tenta novamente
busca_grau(X, Y, GrauAtual, Grau) :-
    GrauAtual < 20,
    NovoGrau is GrauAtual + 1,
    busca_grau(X, Y, NovoGrau, Grau).

% Verifica se existe conexao direta
caminho(X, Y, 1) :-
    conexao(X, Y).

% Procura conexoes indiretas
caminho(X, Y, Grau) :-
    Grau > 1,
    conexao(X, Z),
    NovoGrau is Grau - 1,
    caminho(Z, Y, NovoGrau).


/*PARTE 3:
Consultas complexas
*/

/* academico_isolado(P): Identifica professores que nao possuem
orientandos, direta ou indiretamente */

% academico_isolado(P)

academico_isolado(P) :-
    professor(P, _, _),             % Verifica se P esta cadastrado como professor
    \+ ancestral_academico(P, _).   % Verifica se P nao possui orientandos


/* conflito_horario(E1, E2, D): Identifica dois estudantes diferentes
que cursam a mesma disciplina no mesmo semestre, mas possuem
orientadores de departamentos diferentes */

% conflito_horario(E1, E2, D)

conflito_horario(E1, E2, D) :-
    dif(E1, E2),                    % Garante que os estudantes sejam diferentes
    cursa(E1, D, S),                % Verifica a disciplina e o semestre cursado por E1
    cursa(E2, D, S),                % Verifica se E2 cursa a mesma disciplina no mesmo semestre
    orienta(P1, E1),                % Identifica o orientador de E1
    orienta(P2, E2),                % Identifica o orientador de E2
    professor(P1, Dep1, _),         % Identifica o departamento do orientador de E1
    professor(P2, Dep2, _),         % Identifica o departamento do orientador de E2
    dif(Dep1, Dep2).                % Verifica se os orientadores pertencem a departamentos diferentes


/********************************************************
TESTES DE CONSULTAS

PARTE 2:

?- colega_turma(isadora, amanda).
?- colega_turma(francesco, miguel).
?- colega_turma(luane, catatau).

?- ancestral_academico(anderson, isadora).
?- ancestral_academico(henry, luane).
?- ancestral_academico(isabel, luane).

?- rede_colaboracao(isadora, amanda, Grau).
?- rede_colaboracao(anderson, francesco, Grau).

PARTE 3:

?- academico_isolado(otavio).
?- academico_isolado(soraia).
?- academico_isolado(agustini).
?- conflito_horario(E1, E2, D).

********************************************************/

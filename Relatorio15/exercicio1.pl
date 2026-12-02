aliado(R1, R2) :- alianca(R1, R2).
aliado(R1, R2) :- alianca(R2, R1).

mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, Reino),
    \+ banido(Mercador).

mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, OutroReino),
    aliado(OutroReino, Reino),
    \+ banido(Mercador).
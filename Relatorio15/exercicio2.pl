por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).

por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),
    por_meio(Z, Destino, Meio).
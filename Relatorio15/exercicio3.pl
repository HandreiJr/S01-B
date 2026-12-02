rota_bidirecional(C1, C2) :- rota(C1, C2, _).
rota_bidirecional(C1, C2) :- rota(C2, C1, _).

troca(C1, C2) :-
    rota_bidirecional(C1, C2),
    reino(C1, R1),
    reino(C2, R2),
    R1 \= R2,
    produz(C1, Produto),
    \+ produz(C2, Produto).
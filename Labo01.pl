%roles
agente(leon).
estudiante(ashley).
espia(ada).
investigador(luis).

%edades
edad(leon,   27).
edad(ashley, 20).
edad(ada,    26).
edad(luis,   32).

%armamento
arma(leon, pistola).
arma(leon, cuchillo).
arma(ada,  pistola).
arma(luis, cuchillo).

arma_de_fuego(pistola).

%enemigos
enemigo(ganados).
enemigo(regeneradores).

infectado_por(ganados, las_plagas).
infectado_por(regeneradores, las_plagas).

%donde aparecen los enemigos
aparece(ganados, pueblo).
aparece(ganados, castillo).
aparece(regeneradores, castillo).
aparece(regeneradores, isla).

%zona y dificultad
dificultad(pueblo, alta).
dificultad(castillo, alta).
dificultad(isla, muy_alta).

%donde aparecen personajess
esta_en(leon, pueblo).
esta_en(luis, pueblo).
esta_en(ada,  pueblo).
esta_en(ada,  castillo).


%REGLAS

% R1
peligroso(P) :- arma(P, A), arma_de_fuego(A), edad(P, E), E > 25.

% R2
zona_riesgosa(Z) :- dificultad(Z, alta) ; dificultad(Z, muy_alta).

% R3
combate_probable(P, E, Z) :- esta_en(P, Z), aparece(E, Z), zona_riesgosa(Z), once(arma(P, _A)).

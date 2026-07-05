:- consult(canierias).

:- set_test_options([format(log)]).

:- begin_tests(canierias).

test(precio_codo) :-
  precio(codo(rojo), 5).

test(precio_canilla_triangular, nondet) :-
  precio(canilla(triangular, azul, 3), 20).

test(precio_canilla_no_triangular_angosta, nondet) :-
  precio(canilla(cuadrada, azul, 5), 12).

test(precio_canilla_no_triangular_ancha) :-
  precio(canilla(cuadrada, negro, 6), 15).

test(precio_canio) :-
  precio(canio(10, rojo), 30).

test(precio_canieria_vacia) :-
  precio([], 0).

test(precio_canieria_con_piezas, nondet) :-
  precio([codo(azul), canilla(triangular, rojo, 4), canio(2, negro), canilla(cuadrada, rojo, 5)], 43).

test(puedo_enchufar_piezas_directas_por_regla, nondet) :-
  puedoEnchufar(codo(azul), canio(1, rojo)).

test(puedo_enchufar_piezas_directas_por_igualdad, nondet) :-
  puedoEnchufar(codo(negro), canilla(cuadrada, negro, 4)).

test(no_puedo_enchufar_piezas, fail) :-
  puedoEnchufar(codo(azul), canilla(cuadrada, negro, 4)).

test(puedo_enchufar_pieza_con_canieria, nondet) :-
  puedoEnchufar(codo(azul), [canio(2, rojo), codo(negro)]).

test(puedo_enchufar_canieria_con_pieza, nondet) :-
  puedoEnchufar([canio(2, rojo), codo(negro)], canilla(cuadrada, negro, 3)).

test(puedo_enchufar_canieria_con_canieria, nondet) :-
  puedoEnchufar([codo(azul), canio(1, rojo)], [canilla(triangular, rojo, 1)]).

test(puedo_enchufar_extremo_izquierdo_a_la_izquierda, nondet):-
  puedoEnchufar(extremo(izquierdo, rojo), codo(rojo)).

test(no_puedo_enchufar_extremo_izquierdo_a_la_derecha, fail):-
  puedoEnchufar(codo(rojo), extremo(izquierdo, rojo)).

test(no_puedo_enchufar_extremo_derecho_a_la_izquierda, fail):-
  puedoEnchufar(extremo(derecho, rojo), codo(rojo)).

test(puedo_enchufar_extremo_derecho_a_la_derecha, nondet):-
  puedoEnchufar(codo(rojo), extremo(derecho, rojo)).

test(canieria_de_una_pieza_siempre_esta_bien_armada, nondet):-
  canieriaBienArmada([codo(rojo)]).

test(canieria_con_piezas_enchufables_esta_bien_armada, nondet):-
  canieriaBienArmada([codo(rojo), codo(rojo)]).

test(canieria_con_piezas_no_enchufables_no_esta_bien_armada, fail):-
  canieriaBienArmada([codo(azul), extremo(izquierdo, rojo), codo(negro)]).

:- end_tests(canierias).

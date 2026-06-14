% canieria es una lista de piezas
precio(codo( _ ), 5).  %precio/2
precio(canilla(triangular, _ , _ ), 20). %precio/2
precio(canilla(Forma, _ , Ancho), 12):-
  Forma \= triangular, 
  Ancho =< 5. 
precio(canilla(Forma, _ , Ancho), 15):-
  Forma \= triangular, 
  Ancho > 5. 
precio(canio(Largo, _ ), Precio):-
  Precio is 3 * Largo.
precio([], 0).
precio([Pieza|Piezas], Precio):-
  precio(Pieza, PrecioPieza),
  precio(Piezas, PrecioResto),
  Precio is PrecioPieza + PrecioResto.

puedoEnchufar(PiezaIzquierda, PiezaDerecha):-
  color(PiezaIzquierda, ColorIzquierdo),
  color(PiezaDerecha, ColorDerecho),
  coloresEnchufables(ColorIzquierdo, ColorDerecho).
puedoEnchufar(PiezaIzquierda, [PiezaDerecha|_]):-
  puedoEnchufar(PiezaIzquierda, PiezaDerecha).
puedoEnchufar(CanieriaIzquierda, PiezaOCanieriaDerecha):-
  last(CanieriaIzquierda, PiezaIzquierda),
  puedoEnchufar(PiezaIzquierda, PiezaOCanieriaDerecha).

coloresEnchufables(azul, rojo).
coloresEnchufables(rojo, negro).
coloresEnchufables(Color, Color).

color(codo(Color), Color).
color(canilla(_, Color, _), Color).
color(canio(_, Color), Color).
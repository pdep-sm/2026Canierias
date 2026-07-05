% Relación de una pieza con su precio
precio(codo( _ ), 5).  
precio(canilla(triangular, _ , _ ), 20). 
precio(canilla(Forma, _ , Ancho), 12):-
  Forma \= triangular, 
  Ancho =< 5. 
precio(canilla(Forma, _ , Ancho), 15):-
  Forma \= triangular, 
  Ancho > 5. 
precio(canio(Largo, _ ), Precio):-
  Precio is 3 * Largo.
% Canieria es una lista de piezas, su precio total es el de la primera pieza sumado al precio del resto de las piezas.
precio([], 0).
precio([Pieza|Piezas], Precio):-
  precio(Pieza, PrecioPieza),
  precio(Piezas, PrecioResto),
  Precio is PrecioPieza + PrecioResto.

% puedoEnchufar/2 para 2 piezas
puedoEnchufar(PiezaIzquierda, PiezaDerecha):-
  PiezaIzquierda \= extremo(derecho, _ ),
  PiezaDerecha \= extremo(izquierdo, _ ),
  color(PiezaIzquierda, ColorIzquierdo),  % trabajo con cualquier pieza en forma polimórfica
  color(PiezaDerecha, ColorDerecho),
  coloresEnchufables(ColorIzquierdo, ColorDerecho).
% puedoEnchufar/2 para una pieza y una cañería
puedoEnchufar(PiezaIzquierda, [PiezaDerecha|_]):-
  puedoEnchufar(PiezaIzquierda, PiezaDerecha).
% puedoEnchufar/2 para una cañería y otra cosa
puedoEnchufar(CanieriaIzquierda, PiezaOCanieriaDerecha):-
  last(CanieriaIzquierda, PiezaIzquierda),
  puedoEnchufar(PiezaIzquierda, PiezaOCanieriaDerecha).

coloresEnchufables(azul, rojo).
coloresEnchufables(rojo, negro).
coloresEnchufables(Color, Color).

% Esto "resuelve" el polimorfismo, abstrayendo de los detalles de cada pieza al usuario.
color(codo(Color), Color).
color(canilla( _ , Color, _), Color).
color(canio( _ , Color), Color).
color(extremo( _ , Color), Color).


canieriaBienArmada([_]).
canieriaBienArmada([Pieza|Canieria]):-
  puedoEnchufar(Pieza, Canieria),
  canieriaBienArmada(Canieria).
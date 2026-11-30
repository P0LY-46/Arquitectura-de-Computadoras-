#serie de fibonacci modificado para sacar el enesimo termino 
#inicializacion de registro 
add $1, $0, $0	#$1 = 0 (primer termino, F(0))
li $2, 1		#$2 = 1 (segundo termino , F(1))
li $3, 5		#$3 = n (termino a calcular )
li $4, 1		#$4 = 1 (decremento para el contador)
add $5, $0, $0	#$5 = 0 (acumulador para el resultado)

#Bucle principal 

next:
beq $3, $0, out 	#termina el ciclo y salta a 'out'
add $5, $1, $2	#calcula el siguiente termino
add $1, $2, $0	#actualiza el valor anterior del anterior al  valor anterior
add $2, $5, $0	#actualiza el valor anterior al valor nuevo calculado
sub $3, $3, $4	# decrementamos el contador n
beq$0, $0, next	#Salto inconcidcional a next

out:

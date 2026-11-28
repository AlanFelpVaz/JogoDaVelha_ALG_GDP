programa{
	inclua biblioteca Util --> u



	funcao jogar(cadeia mat[][], inteiro jog1, inteiro vet[]){
		inteiro i, j, linha, coluna, ind, esc = 0
		cadeia x, y, vencedor
		logico sair = falso
		
		//Simbolo dos Jogadores
		se(jog1 == 1){
			x = " X "
			y = " O "
		}senao{
			x = " O "
			y = " X "
		}

		//Jogadas
		para(ind = 0; ind < 9; ind++){

			para(i = 0; i < 3; i++){
				escreva("\n")
				para(j = 0; j < 3; j++){
					escreva(mat[i][j])
			}
		}
		escreva("\n")

			
			se(ind %2 == 0){
				faca{
				faca{
				escreva("\nJogador 1° digite a linha: ")
				leia(linha)
				sair = falso
				se(linha < 1 ou linha > 3){
					escreva("\n")
					escreva("entrada inválida!\n")
					u.aguarde(1500)
					sair = verdadeiro
				}
				}enquanto(sair)	
			
				faca{
				escreva("\nDigite a Coluna: ")
				leia(coluna)
				sair = falso
				se(coluna < 1 ou coluna > 3){
					escreva("\n")
					escreva("entrada inválida!\n")
					u.aguarde(1500)
					sair = verdadeiro
				}
				
				
				}enquanto(sair)
				linha = linha - 1
				coluna = coluna - 1
				
				//trava de sobreposição 
					se(mat[linha][coluna] == y ou mat[linha][coluna] == x){
					escreva("\n")
					escreva("entrada inválida! Casa ja ocupada\n")
					u.aguarde(1500)
					sair = verdadeiro
					}senao{
				
					mat[linha][coluna] = x
					limpa()
					sair = falso
					}
				
				}enquanto(sair)
			}
				senao{
					faca{
					faca{
				escreva("\nJogador 2° digite a linha: ")
				leia(linha)
				sair = falso
				se(linha < 1 ou linha > 3){
					escreva("\n")
					escreva("entrada inválida!\n")
					u.aguarde(1500)
					sair = verdadeiro
				}
				}enquanto(sair)	
			
				faca{
				escreva("\nDigite a Coluna: ")
				leia(coluna)
				sair = falso
				se(coluna < 1 ou coluna > 3){
					escreva("\n")
					escreva("entrada inválida!\n")
					u.aguarde(1500)
					sair = verdadeiro
					}
					}enquanto(sair)
					linha = linha - 1
					coluna = coluna - 1

					//trava de sobreposição 
					se(mat[linha][coluna] == y ou mat[linha][coluna] == x){
					escreva("\n")
					escreva("entrada inválida! Casa ja ocupada\n")
					u.aguarde(1500)
					sair = verdadeiro
					}senao
						{
						mat[linha][coluna] = y
						limpa()
						}
				
			}enquanto(sair)
				}

			 
				

				//Vencedor
				para(i = 0; i < 3; i++){
					se(mat[i][0] == mat[i][1] e mat[i][1] == mat[i][2]){
						ind = 9
						vencedor = mat[i][0]
						se(vencedor == " X "){
							vet[0] = +1
						}senao{
							vet[1] = +1
						}

						
						escreva("\n|+++++++++++++++++++++++++|")
						escreva("\n|++++++ ",vencedor," Venceu!"," ++++++|")
						escreva("\n|+++++++++++++++++++++++++|")
						u.aguarde(1500)
					}
					senao se(mat[0][i] == mat[1][i] e mat[0][i] == mat[2][i]){
						ind = 9
						vencedor = mat[0][i]
						se(vencedor == " X "){
							vet[0] = +1
						}senao{
							vet[1] = +1
						}

						escreva("\n|+++++++++++++++++++++++++|")
						escreva("\n|++++++ ",vencedor," Venceu!"," ++++++|")
						escreva("\n|+++++++++++++++++++++++++|")
						u.aguarde(1500)
					}
					senao se(mat[0][0] == mat[1][1] e mat[0][0] == mat[2][2]){
						ind = 9
						vencedor = mat[0][0]
						se(vencedor == " X "){
							vet[0] = +1
						}senao{
							vet[1] = +1
						}

						
						escreva("\n|+++++++++++++++++++++++++|")
						escreva("\n|++++++ ",vencedor," Venceu!"," ++++++|")
						escreva("\n|+++++++++++++++++++++++++|")
						u.aguarde(1500)
					}
					senao se(mat[0][2] == mat[1][1] e mat[0][2] == mat[2][1]){
						ind = 9
						vencedor = mat[0][0]
						se(vencedor == " X "){
							vet[0] = +1
						}senao{
							vet[1] = +1
						}

						
						escreva("\n|+++++++++++++++++++++++++|")
						escreva("\n|++++++ ",vencedor," Venceu!"," ++++++|")
						escreva("\n|+++++++++++++++++++++++++|")
						u.aguarde(1500)
					}
		}


		
		}
		
		
		
	
	}

	funcao inteiro escolhaJogador(inteiro jogador){
		logico sair = verdadeiro
		inteiro esc
		cadeia pausa
		
		faca{
			limpa()
			escreva("Jogador 1, escolha X ou O \n")
			escreva("1 - X\n",
				   "2 - O\n")
			leia(esc)
			se(esc < 1 ou esc > 2){
				escreva("\n")
				escreva("entrada inválida!\n")
				u.aguarde(1500)
			}senao{
				se(esc == 1){
					limpa()
					escreva("Jogador 1 : ", "X\n", "Jogador 2 : O\n")
					escreva("pressione enter para continuar.\n")
					leia(pausa)
					sair = falso
				}senao{
					limpa()
					escreva("Jogador 1 : ", "O\n", "Jogador 2 : X\n")
					escreva("pressione enter para continuar.\n")
					leia(pausa)
					sair = falso
				}
			}
		}enquanto(sair)

		jogador = esc
		
		retorne jogador
	}

	funcao menuInicio(cadeia velha[][],inteiro jogador1,inteiro vencedor[]){
		logico sair = verdadeiro
		inteiro menu = 0
		faca{
			limpa()
			escreva("====================\n")
			escreva("    jogo da velha   \n")
			escreva("====================\n")
			
			escreva("\n1 - jogar\n",
				   "2 - Ver placar\n",
				   "3 - sair\n")
			leia(menu)

			escolha(menu){

				//jogar
				caso 1:
					jogar(velha, jogador1, vencedor)
				pare
				
				//Ver placar de vencedores
				caso 2:
					placar(vencedor)
				pare
				
				//Sair do programa
				caso 3:
				
					limpa()
					escreva("Saindo do programa!\n")
					para(inteiro i = 5; i > 0; i--){
						escreva(i,"\n")
						u.aguarde(450)
					}
					sair = falso
				pare
			}

			
		}enquanto(sair)
	}

	//Placar
	funcao placar(inteiro vencedor[]){
		cadeia pausa
		escreva("X Venceu: ",vencedor[0], " Vezes!!")
		escreva("\nO Venceu: ",vencedor[1], " Vezes!!")
		u.aguarde(1500)
		escreva("\npressione enter para continuar.\n")
		leia(pausa)
		
	}
	
	funcao inicio(){
		cadeia velha[3][3] = {
			{" 1 1 "," 1 2 "," 1 3 "},
			{" 2 1 "," 2 2 "," 2 3 "},
			{" 3 1 "," 3 2 "," 3 3 "}
			}
		inteiro jogador1 = 0, jogador2 = 0
		inteiro escJogador = 0
		inteiro vencedor[2]

		escreva("====================\n")
		escreva("    jogo da velha   \n")
		escreva("====================\n")
		u.aguarde(2000)
		limpa()
		
		jogador1 = escolhaJogador(escJogador)

		
		
		menuInicio(velha, jogador1, vencedor)
		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 5502; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */
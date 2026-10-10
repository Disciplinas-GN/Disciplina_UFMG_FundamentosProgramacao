hanoi <- function(n, origem, auxiliar, destino) {
  
  # Caso mais simples
  if (n == 1) {
    
    cat(
      "Mova o disco", n,
      ":", origem, "->", destino, "\n"
    )
    
  } else {
    
    # 1. Resolva o problema menor
    hanoi(
      n - 1,
      origem,
      destino,
      auxiliar
    )
    
    # 2. Mova o maior disco
    cat(
      "Mova o disco", n,
      ":", origem, "->", destino, "\n"
    )
    
    # 3. Resolva o segundo problema menor
    hanoi(
      n - 1,
      auxiliar,
      origem,
      destino
    )
  }
}


hanoi(n = 10, origem = "A", auxiliar = "B", destino = "C")


hanoi <- function(n, origem, auxiliar, destino) {
  
  print(paste("ENTREI:", n, origem, destino))
  
  if (n == 1) {
    
    print(paste("MOVIMENTO:", origem, "->", destino))
    
  } else {
    
    hanoi(n - 1, origem, destino, auxiliar)
    
    print(paste("MOVIMENTO:", origem, "->", destino))
    
    hanoi(n - 1, auxiliar, origem, destino)
  }
  
  print(paste("SAÍ:", n, origem, destino))
}


hanoi(n = 3, origem = "A", auxiliar = "B", destino = "C")

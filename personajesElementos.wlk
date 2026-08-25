
object luisa {
  
}

object floki {
    var armaActual = ballesta

  method encontrar(elemento) {
    elemento.recibirAtaque(armaActual)
  }
}

object mario {
  method encontrar(elemento) {
    
  }
}

object ballesta {
  method potencia() = 4
  var flechas = 10
  method estaCargada() {
    return flechas > 0
  }
  method atacar() {
    flechas -= 1
  }
}

object jabalina {
  method name() = true 
}

object castillo {
  method altura() = 20 
  var defensa = 150

}

object aurora {
  method altura() = 1
  var estaViva = true

  
}

object tipa {
  var altura = 8


}









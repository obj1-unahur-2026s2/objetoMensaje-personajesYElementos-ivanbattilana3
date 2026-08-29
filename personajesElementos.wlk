
object luisa {
    var personajeActivo = floki

    method aparece(unElemento) {
      personajeActivo.encontrar(unElemento)
    }
    method cambiarJugador(personaje) {
      personajeActivo = personaje
    }
}

object floki {
    var armaActual = ballesta

  method encontrar(elemento) {
    elemento.recibirAtaque(armaActual)
    armaActual.descargar()
  }
  method cambiarArma(arma) {
    armaActual = arma
  }
}

object mario {
  var valorRecolectado = 0
  var ultimoElemento = aurora

  method encontrar(elemento) {
    valorRecolectado += elemento.recibirTrabajo()
    ultimoElemento = elemento
  }
  method estaFeliz() {
    valorRecolectado >= 50 or ultimoElemento.altura() > 10
  }
}

object ballesta {
  method potencia() = 4
  var flechas = 10
  method estaCargada() {
    return flechas > 0
  }
  method descargar() {
    if(self.estaCargada()){
      flechas -= 1
    }
  }
}

object jabalina {
  method potencia() = 30 
  var estaCargada = true
  method estaCargada() {
    return estaCargada
  }
  method descargar() {
    estaCargada = false
  }
}

object castillo {
  method altura() = 20 
  var defensa = 150

  method recibirAtaque(arma) {
    if (arma.estaCargada()){
      defensa -= arma.potencia() 
    }
  }
  method recibirTrabajo() {
    defensa += 20
    defensa.min(200)
    return defensa / 5
  }
}

object aurora {
  method altura() = 1
  var estaViva = true
  method recibirAtaque(arma) {
    if (arma.estaCargada() and arma.potencia() >= 10){
      estaViva = false
    }
  }
  method recibirTrabajo() {
    return 15
  }
}

object tipa {
  var altura = 8
  method recibirAtaque() {
  }
  method recibirTrabajo() {
    altura += 1 
    return altura * 2
  }

}









object neo {
    var energia = 100
    
    method vitalidad() = energia / 10
    method esElegido() = true
    
    method saltar() {
        energia = energia / 2
    }
}

object morfeo {
    var vitalidad = 8
    var estaCansado = false
    
    method vitalidad() = vitalidad
    method esElegido() = false
    
    method saltar() {
        vitalidad = (vitalidad - 1).max(0)
        estaCansado = !estaCansado
    }
    
}

object trinity {
    method vitalidad() = 0
    method esElegido() = false
    method saltar() { }
}
object nave {
    const pasajeros = #{} 

    method subir(pasajero) { pasajeros.add(pasajero) }
    method bajar(pasajero) { pasajeros.remove(pasajero) }

    // Consultas
    method cantidadPasajeros() = pasajeros.size()

    method pasajeroMasVital() = pasajeros.max({ p => p.vitalidad() })

    method estaEquilibrada() {
        const vitalidades = pasajeros.map({ p => p.vitalidad() })
        return pasajeros.all({ p => 
            p.vitalidad() <= vitalidades.min() * 2 
        })
    }

    method elElegidoEstaEnLaNave() = pasajeros.any({ p => p.esElegido() })

    
    method chocar() {
        pasajeros.forEach({ p => p.saltar() })
        pasajeros.clear() 
    }

    method acelerar() {
        pasajeros.filter({ p => !p.esElegido() }).forEach({ p => p.saltar() })
    }
}
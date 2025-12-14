Algoritmo CajeroAutomatico
    Definir opcionMoneda, i, cantidadBilletes, montoRetiro, resto Como Entero
    Definir hayError Como Logico
    
    Dimension billetesCordobas[6]
    Dimension billetesDolares[5]
    
    // Configuración de billetes
    billetesCordobas[1] <- 1000
    billetesCordobas[2] <- 500
    billetesCordobas[3] <- 200
    billetesCordobas[4] <- 100
    billetesCordobas[5] <- 20
    billetesCordobas[6] <- 10
    
    billetesDolares[1] <- 100
    billetesDolares[2] <- 50
    billetesDolares[3] <- 20
    billetesDolares[4] <- 10
    billetesDolares[5] <- 1
    
    Repetir
        Limpiar Pantalla
        Escribir "===== CAJERO AUTOMATICO ====="
        Escribir "1. Retirar en Cordobas"
        Escribir "2. Retirar en Dolares"
        Escribir "3. Salir"
        Leer opcionMoneda
        
        Si opcionMoneda = 1 O opcionMoneda = 2 Entonces
            Escribir "Ingrese el monto a retirar"
            Leer montoRetiro
            
            hayError <- Falso
            
            Si montoRetiro <= 0 Entonces
                Escribir "Error: El monto debe ser mayor que cero"
                hayError <- Verdadero
            FinSi
            
            Si opcionMoneda = 1 Y (montoRetiro MOD 10 <> 0) Entonces
                Escribir "Error: En Cordobas solo dispensamos billetes de 10 en adelante"
                Escribir "Ingrese un monto multiplo de 10"
                hayError <- Verdadero
            FinSi
            
            Si hayError = Falso Entonces
                resto <- montoRetiro
                Escribir "Desglose de billetes:"
                
                Si opcionMoneda = 1 Entonces
                    Para i <- 1 Hasta 6 Hacer
                        cantidadBilletes <- Trunc(resto / billetesCordobas[i])
                        Si cantidadBilletes > 0 Entonces
                            Escribir cantidadBilletes, " billete(s) de ", billetesCordobas[i]
                            resto <- resto MOD billetesCordobas[i]
                        FinSi
                    FinPara
                Sino
                    Para i <- 1 Hasta 5 Hacer
                        cantidadBilletes <- Trunc(resto / billetesDolares[i])
                        Si cantidadBilletes > 0 Entonces
                            Escribir cantidadBilletes, " billete(s) de ", billetesDolares[i]
                            resto <- resto MOD billetesDolares[i]
                        FinSi
                    FinPara
                FinSi
            FinSi
            
            Esperar Tecla
        FinSi
        
    Hasta Que opcionMoneda = 3
FinAlgoritmo

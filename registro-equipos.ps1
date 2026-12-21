# Actividad 3 - Registro de equipos informaticos
# TRIADA SPORT

function Leer-TextoObligatorio {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Mensaje
    )

    while ($true) {
        try {
            $entrada = Read-Host $Mensaje

            if ([string]::IsNullOrWhiteSpace($entrada)) {
                Write-Host "Este campo no puede quedar vacio. Intentalo de nuevo." -ForegroundColor Yellow
            }
            else {
                return $entrada.Trim()
            }
        }
        catch {
            Write-Host ("No se pudo leer el dato: {0}" -f $_.Exception.Message) -ForegroundColor Red
        }
    }
}

function Leer-Departamento {
    while ($true) {
        try {
            Write-Host ""
            Write-Host "Departamentos disponibles:"
            Write-Host "1. Administracion"
            Write-Host "2. Comercial"
            Write-Host "3. Logistica"

            $entrada = (Read-Host "Selecciona el departamento (1, 2 o 3)").Trim()

            switch -Regex ($entrada) {
                '^(1|Administracion|Administración)$' { return "Administración" }
                '^(2|Comercial)$' { return "Comercial" }
                '^(3|Logistica|Logística)$' { return "Logística" }
                default {
                    Write-Host "Opcion no valida. Elige 1, 2 o 3." -ForegroundColor Yellow
                }
            }
        }
        catch {
            Write-Host ("Error al introducir el departamento: {0}" -f $_.Exception.Message) -ForegroundColor Red
        }
    }
}

function Leer-MemoriaRAM {
    $culturaActual = [System.Globalization.CultureInfo]::CurrentCulture
    $estilosNumero = [System.Globalization.NumberStyles]::Float

    while ($true) {
        try {
            $textoRAM = Read-Host "Cantidad de memoria RAM instalada (en GB)"
            $memoria = 0.0

            # Primero se intenta con la configuracion regional del sistema.
            $esNumeroValido = [double]::TryParse(
                $textoRAM,
                $estilosNumero,
                $culturaActual,
                [ref]$memoria
            )

            # Como alternativa, se admite el punto como separador decimal.
            if (-not $esNumeroValido) {
                $esNumeroValido = [double]::TryParse(
                    $textoRAM,
                    $estilosNumero,
                    [System.Globalization.CultureInfo]::InvariantCulture,
                    [ref]$memoria
                )
            }

            if (-not $esNumeroValido) {
                Write-Host "Introduce una cantidad numerica valida, por ejemplo 8 o 16." -ForegroundColor Yellow
            }
            elseif ($memoria -le 0) {
                Write-Host "La memoria RAM debe ser mayor que cero." -ForegroundColor Yellow
            }
            else {
                return [double]$memoria
            }
        }
        catch {
            Write-Host ("Error al introducir la memoria RAM: {0}" -f $_.Exception.Message) -ForegroundColor Red
        }
    }
}

try {
    Write-Host "==============================================" -ForegroundColor Cyan
    Write-Host " SISTEMA DE REGISTRO DE EQUIPOS - TRIADA SPORT" -ForegroundColor Cyan
    Write-Host "==============================================" -ForegroundColor Cyan
    Write-Host "Introduce los datos del equipo informatico."
    Write-Host ""

    # Datos solicitados al usuario y almacenados en variables.
    $nombreEquipo = Leer-TextoObligatorio -Mensaje "Nombre del equipo informatico"
    $empleadoResponsable = Leer-TextoObligatorio -Mensaje "Nombre del empleado responsable"
    $departamento = Leer-Departamento
    $memoriaRAM = Leer-MemoriaRAM

    # Comprobacion de la cantidad de memoria RAM.
    if ($memoriaRAM -lt 8) {
        $estadoMemoria = "El equipo tiene poca memoria RAM."
    }
    elseif ($memoriaRAM -le 16) {
        $estadoMemoria = "Memoria RAM adecuada."
    }
    else {
        $estadoMemoria = "El equipo dispone de una cantidad elevada de memoria RAM."
    }

    $ramMostrada = $memoriaRAM.ToString("0.##", [System.Globalization.CultureInfo]::CurrentCulture)

    # Ficha final del equipo registrado.
    Write-Host ""
    Write-Host "==============================================" -ForegroundColor Green
    Write-Host "REGISTRO DE EQUIPO - TRIADA SPORT" -ForegroundColor Green
    Write-Host "==============================================" -ForegroundColor Green
    Write-Host ("Nombre del equipo: {0}" -f $nombreEquipo)
    Write-Host ("Empleado responsable: {0}" -f $empleadoResponsable)
    Write-Host ("Departamento: {0}" -f $departamento)
    Write-Host ("Memoria RAM: {0} GB" -f $ramMostrada)
    Write-Host ("Estado de memoria: {0}" -f $estadoMemoria)
    Write-Host "==============================================" -ForegroundColor Green
}
catch {
    Write-Host ""
    Write-Host "Se ha producido un error inesperado durante el registro." -ForegroundColor Red
    Write-Host ("Detalle: {0}" -f $_.Exception.Message) -ForegroundColor Red
}

class Fecha {
  final int dia;
  final int mes;
  final int anio;

  Fecha(this.dia, this.mes, this.anio);

  // Determinar si un año es bisiesto
  static bool esBisiesto(int anio) {
    return (anio % 4 == 0 && anio % 100 != 0) || anio % 400 == 0;
  }

  // Determinar los días de cada mes
  static int diasDelMes(int mes, int anio) {
    if (mes == 2) {
      return esBisiesto(anio) ? 29 : 28;
    }

    if (mes == 4 || mes == 6 || mes == 9 || mes == 11) {
      return 30;
    }

    return 31;
  }

  // Validar manualmente la fecha
  static String? validarFecha(String texto) {
    if (texto.isEmpty) {
      return 'Ingrese su fecha de nacimiento';
    }

    if (!RegExp(r'^[0-9]{2}/[0-9]{2}/[0-9]{4}$').hasMatch(texto)) {
      return 'Utilice el formato dd/mm/aaaa';
    }

    List<String> partes = texto.split('/');

    int dia = int.parse(partes[0]);
    int mes = int.parse(partes[1]);
    int anio = int.parse(partes[2]);

    if (anio < 1) {
      return 'El año no es válido';
    }

    if (mes < 1 || mes > 12) {
      return 'El mes debe estar entre 1 y 12';
    }

    if (dia < 1 || dia > diasDelMes(mes, anio)) {
      return 'El día no es válido para ese mes';
    }

    DateTime hoy = DateTime.now();

    DateTime nacimiento = DateTime(anio, mes, dia);

    if (nacimiento.isAfter(hoy)) {
      return 'La fecha no puede ser futura';
    }

    return null;
  }

  // Convertir los atributos a DateTime
  DateTime obtenerFecha() {
    return DateTime.utc(anio, mes, dia);
  }

  // Obtener la fecha actual sin horas
  DateTime obtenerHoy() {
    DateTime ahora = DateTime.now();

    return DateTime.utc(ahora.year, ahora.month, ahora.day);
  }

  // Ajustar una fecha cuando el día no existe
  DateTime ajustarFecha(int a, int m, int d) {
    int limite = diasDelMes(m, a);

    if (d > limite) {
      d = limite;
    }

    return DateTime.utc(a, m, d);
  }

  // Calcular la edad exacta
  List<int> calcularEdad() {
    DateTime hoy = obtenerHoy();

    int anios = hoy.year - anio;

    DateTime aniversario = ajustarFecha(anio + anios, mes, dia);

    if (aniversario.isAfter(hoy)) {
      anios--;
    }

    int meses = 0;

    DateTime base = ajustarFecha(anio + anios, mes, dia);

    // Contar los meses completos
    for (int i = 1; i <= 11; i++) {
      int nuevoMes = mes + i;
      int nuevoAnio = anio + anios;

      if (nuevoMes > 12) {
        nuevoMes -= 12;
        nuevoAnio++;
      }

      DateTime siguiente = ajustarFecha(nuevoAnio, nuevoMes, dia);

      if (siguiente.isAfter(hoy)) {
        break;
      }

      meses = i;
      base = siguiente;
    }

    int dias = hoy.difference(base).inDays;

    return [anios, meses, dias];
  }

  // Obtener la fecha del próximo cumpleaños
  DateTime proximoCumpleanios() {
    DateTime hoy = obtenerHoy();

    DateTime cumpleanios = ajustarFecha(hoy.year, mes, dia);

    if (cumpleanios.isBefore(hoy)) {
      cumpleanios = ajustarFecha(hoy.year + 1, mes, dia);
    }

    return cumpleanios;
  }

  // Días restantes para el cumpleaños
  int diasParaCumpleanios() {
    return proximoCumpleanios().difference(obtenerHoy()).inDays;
  }

  
  int calcularZeller() {
    int q = dia;
    int m = mes;
    int a = anio;

    if (m == 1 || m == 2) {
      m += 12;
      a--;
    }

    int k = a % 100;
    int j = a ~/ 100;

    int h = (q + (13 * (m + 1)) ~/ 5 + k + k ~/ 4 + j ~/ 4 + 5 * j) % 7;

    return h;
  }

  // Día de la semana según Zeller
  String diaSegunZeller() {
    List<String> dias = [
      'Sábado',
      'Domingo',
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
    ];

    return dias[calcularZeller()];
  }

  // Día de la semana según DateTime
  String diaSegunDateTime() {
    List<String> dias = [
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
      'Sábado',
      'Domingo',
    ];

    return dias[obtenerFecha().weekday - 1];
  }

  // Comparar los resultados
  bool comprobarZeller() {
    return diaSegunZeller() == diaSegunDateTime();
  }

  // Determinar el signo zodiacal
  String signoZodiacal() {
    if ((mes == 3 && dia >= 21) || (mes == 4 && dia <= 19)) {
      return 'Aries';
    } else if ((mes == 4 && dia >= 20) || (mes == 5 && dia <= 20)) {
      return 'Tauro';
    } else if ((mes == 5 && dia >= 21) || (mes == 6 && dia <= 20)) {
      return 'Géminis';
    } else if ((mes == 6 && dia >= 21) || (mes == 7 && dia <= 22)) {
      return 'Cáncer';
    } else if ((mes == 7 && dia >= 23) || (mes == 8 && dia <= 22)) {
      return 'Leo';
    } else if ((mes == 8 && dia >= 23) || (mes == 9 && dia <= 22)) {
      return 'Virgo';
    } else if ((mes == 9 && dia >= 23) || (mes == 10 && dia <= 22)) {
      return 'Libra';
    } else if ((mes == 10 && dia >= 23) || (mes == 11 && dia <= 21)) {
      return 'Escorpio';
    } else if ((mes == 11 && dia >= 22) || (mes == 12 && dia <= 21)) {
      return 'Sagitario';
    } else if ((mes == 12 && dia >= 22) || (mes == 1 && dia <= 19)) {
      return 'Capricornio';
    } else if ((mes == 1 && dia >= 20) || (mes == 2 && dia <= 18)) {
      return 'Acuario';
    } else {
      return 'Piscis';
    }
  }

  // Estación del año (hemisferio norte)
  String estacionDelAnio() {
    if (mes >= 3 && mes <= 5) {
      return 'Primavera';
    } else if (mes >= 6 && mes <= 8) {
      return 'Verano';
    } else if (mes >= 9 && mes <= 11) {
      return 'Otoño';
    } else {
      return 'Invierno';
    }
  }

  // Contar los años bisiestos vividos
  int contarBisiestos() {
    int contador = 0;
    int anioActual = obtenerHoy().year;

    for (int i = anio; i <= anioActual; i++) {
      if (esBisiesto(i)) {
        contador++;
      }
    }

    return contador;
  }

  // Formatear una fecha
  String formatearFecha(DateTime fecha) {
    String d = fecha.day.toString().padLeft(2, '0');
    String m = fecha.month.toString().padLeft(2, '0');
    String a = fecha.year.toString().padLeft(4, '0');

    return '$d/$m/$a';
  }
}

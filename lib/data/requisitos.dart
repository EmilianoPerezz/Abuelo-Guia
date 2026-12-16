import 'package:material_ui/material_ui.dart';

class Requisito {
  final String id;
  final String nombre;
  final String detalle;

  const Requisito(this.id, this.nombre, this.detalle);
}

class Modulo {
  final String nombre;
  final String direccion;
  final String aviso;
  final double latitud;
  final double longitud;

  const Modulo({
    required this.nombre,
    required this.direccion,
    required this.aviso,
    required this.latitud,
    required this.longitud,
  });
}

const Modulo moduloIdey = Modulo(
  nombre: 'Módulo de registro (IDEY)',
  direccion: 'Calle 60 número 312, colonia Alcalá Martín, Mérida, Yucatán',
  aviso: 'Se usó para registro en octubre de 2026. La sede puede cambiar.',
  latitud: 20.9855,
  longitud: -89.6240,
);

const Modulo delegacionBienestar = Modulo(
  nombre: 'Delegación del Bienestar',
  direccion: 'Calle 58 número 499, entre 19 y 21, colonia Alcalá Martín, Mérida, Yucatán',
  aviso: 'Teléfono: 999 926 6004. Llame antes de ir.',
  latitud: 20.9885,
  longitud: -89.6185,
);

const Modulo moduloInapam = Modulo(
  nombre: 'Módulo INAPAM La Mejorada',
  direccion: 'Calle 61 número 444, entre 50 y 52, colonia Centro, Mérida, Yucatán',
  aviso: 'Teléfono: 999 923 9600. Llame antes de ir.',
  latitud: 20.9683,
  longitud: -89.6164,
);

class TipoTramite {
  final String id;
  final String titulo;
  final String nombreOficial;
  final String paraQuien;
  final IconData icono;
  final List<String> documentos;
  final String notaExtra;
  final List<String> preguntas;
  final List<Modulo> modulos;

  const TipoTramite({
    required this.id,
    required this.titulo,
    required this.nombreOficial,
    required this.paraQuien,
    required this.icono,
    required this.documentos,
    required this.notaExtra,
    required this.preguntas,
    required this.modulos,
  });

  List<Requisito> get requisitos => documentos.map((id) => catalogo[id]!).toList();
}

const Map<String, Requisito> catalogo = {
  'identificacion': Requisito(
    'identificacion',
    'Identificación oficial vigente',
    'Credencial del INE, pasaporte u otra identificación oficial que no esté vencida.',
  ),
  'curp': Requisito(
    'curp',
    'CURP',
    'Clave Única de Registro de Población, impresa y reciente.',
  ),
  'acta': Requisito(
    'acta',
    'Acta de nacimiento',
    'Acta de nacimiento que se pueda leer bien.',
  ),
  'domicilio': Requisito(
    'domicilio',
    'Comprobante de domicilio',
    'Recibo de luz, agua, teléfono o predial con fecha de máximo 6 meses.',
  ),
  'fotografia': Requisito(
    'fotografia',
    'Fotografía reciente',
    'Foto de la cara de la persona, reciente, de frente y con fondo claro.',
  ),
};

const List<TipoTramite> tramites = [
  TipoTramite(
    id: 'pension',
    titulo: 'Pensión para adultos mayores',
    nombreOficial: 'Pensión para el Bienestar de las Personas Adultas Mayores',
    paraQuien: 'Para personas de 65 años o más',
    icono: Icons.elderly,
    documentos: ['identificacion', 'curp', 'acta', 'domicilio'],
    notaExtra:
        'Lleve también por escrito un número de teléfono de usted y otro de un familiar o persona de confianza.',
    preguntas: [
      '¿Cuánto dinero me dan y cada cuándo?',
      '¿Cuándo me toca registrarme?',
      '¿Puede ir un familiar por mí?',
    ],
    modulos: [moduloIdey, delegacionBienestar],
  ),
  TipoTramite(
    id: 'inapam',
    titulo: 'Credencial INAPAM',
    nombreOficial: 'Credencial del Instituto Nacional de las Personas Adultas Mayores (INAPAM)',
    paraQuien: 'Para personas de 60 años o más. Da descuentos.',
    icono: Icons.badge_outlined,
    documentos: ['identificacion', 'curp', 'acta', 'domicilio', 'fotografia'],
    notaExtra:
        'El trámite es gratuito y en persona. Lleve originales y copias, y pregunte en el módulo el tamaño de la fotografía.',
    preguntas: [
      '¿Qué descuentos me da la credencial?',
      '¿Cuánto cuesta la credencial?',
      '¿Cómo debe ser mi fotografía?',
    ],
    modulos: [moduloInapam],
  ),
  TipoTramite(
    id: 'mujeres',
    titulo: 'Pensión Mujeres Bienestar',
    nombreOficial: 'Pensión Mujeres Bienestar',
    paraQuien: 'Para mujeres de 60 a 64 años',
    icono: Icons.woman,
    documentos: ['identificacion', 'curp', 'acta', 'domicilio'],
    notaExtra:
        'Lleve también un número de teléfono de contacto. El registro es en persona, solo en las fechas que anuncie la Secretaría de Bienestar.',
    preguntas: [
      '¿Cuánto dinero me dan y cada cuándo?',
      '¿Cuándo me toca registrarme?',
      '¿Qué pasa cuando cumpla 65 años?',
    ],
    modulos: [moduloIdey, delegacionBienestar],
  ),
];

const String notaOficial =
    'Esta app solo lo orienta. Confirme los requisitos en el módulo oficial o en gob.mx antes de ir.';

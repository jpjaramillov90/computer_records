class Computer {
  int? id;
  String tipo;
  String marca;
  String cpu;
  String ram;
  String hdd;

  Computer({
    this.id,
    required this.tipo,
    required this.marca,
    required this.cpu,
    required this.ram,
    required this.hdd,
  });

  // Convertir objeto a mapa (para SQLite)
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'tipo': tipo,
      'marca': marca,
      'cpu': cpu,
      'ram': ram,
      'hdd': hdd,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  // Crear objeto desde un mapa
  factory Computer.fromMap(Map<String, dynamic> map) {
    return Computer(
      id: map['id'],
      tipo: map['tipo'],
      marca: map['marca'],
      cpu: map['cpu'],
      ram: map['ram'],
      hdd: map['hdd'],
    );
  }
}

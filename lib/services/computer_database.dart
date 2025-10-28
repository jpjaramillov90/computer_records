import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/computer.dart';

class ComputerDatabase {
  static final ComputerDatabase instance = ComputerDatabase._init();
  static Database? _database;

  ComputerDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('computers.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE computers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tipo TEXT NOT NULL,
        marca TEXT NOT NULL,
        cpu TEXT NOT NULL,
        ram TEXT NOT NULL,
        hdd TEXT NOT NULL
      )
    ''');
  }

  // INSERT
  Future<int> insertComputer(Computer computer) async {
    final db = await instance.database;
    return await db.insert('computers', computer.toMap());
  }

  // SELECT ALL
  Future<List<Computer>> getAllComputers() async {
    final db = await instance.database;
    final result = await db.query('computers', orderBy: 'id ASC');
    return result.map((map) => Computer.fromMap(map)).toList();
  }

  // UPDATE
  Future<int> updateComputer(Computer computer) async {
    final db = await instance.database;
    return await db.update(
      'computers',
      computer.toMap(),
      where: 'id = ?',
      whereArgs: [computer.id],
    );
  }

  // DELETE
  Future<int> deleteComputer(int id) async {
    final db = await instance.database;
    return await db.delete('computers', where: 'id = ?', whereArgs: [id]);
  }

  // CLOSE
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

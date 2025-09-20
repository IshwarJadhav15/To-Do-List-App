import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class TodoDatabase {
  Future<Database> createDB() async {
    return openDatabase(
      join(await getDatabasesPath(), 'todoDb.db'),
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "create table Todo(id INTEGER PRIMARY KEY AUTOINCREMENT,title text,description text,date text)",
        );
      },
    );
  }

  Future<List<Map>> getTodoItem() async {
    Database localDb = await createDB();
    return await localDb.query('Todo');
  }

  Future<void> insertTodoItem(Map<String, dynamic> obj) async {
    Database localDb = await createDB();
    localDb.insert('Todo', obj);
  }

  Future<void> updateTodoItem(Map<String, dynamic> obj) async {
    Database localDb = await createDB();
    localDb.update('Todo', obj, where: 'id = ?', whereArgs: [obj['id']]);
  }

  Future<void> deleteTodoItem(int id) async {
    Database localDb = await createDB();
    localDb.delete('Todo', where: 'id = ?', whereArgs: [id]);
  }
}

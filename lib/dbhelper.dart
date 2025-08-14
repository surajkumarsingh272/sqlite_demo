import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DbHelper {
  static Database? database;

  static Future<void> getDataBase() async {
    if (database == null) {
      var dbPath = await getDatabasesPath();
      var addDataBaseName = join(dbPath, "suraj.db");
      database =
      await openDatabase(addDataBaseName, version: 1, onCreate: (db, version) {
        db.execute("CREATE TABLE students(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, email TEXT, image TEXT)");
      },);
    }
  }


  static Future<int?> insertStudents(Map<String, dynamic> data) async {
    await getDataBase();
    return await database?.insert("students", data);
  }

  static Future<List<Map<String, Object?>>?> selectStudents() async {
    await getDataBase();
    return await database?.query("students", orderBy: 'id DESC',);
  }


  static Future<void> updateData(Map<String, dynamic> data, int id) async {
    await getDataBase();
    database?.update("students", data, where: "id=?", whereArgs:[id]);
  }


  static Future<void> deleteStudent(int id) async {
      await getDataBase();
      database?.delete("students",where: "id = ?", whereArgs: [id],);
  }


}
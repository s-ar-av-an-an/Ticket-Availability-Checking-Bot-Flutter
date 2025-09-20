import 'package:external_path/external_path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class Database{
  static var database;
  static Future<bool> establishConnection()async{
    var databasesPath = await ExternalPath.getExternalStoragePublicDirectory(ExternalPath.DIRECTORY_DOCUMENTS);
    String path = p.join(databasesPath,'taskdata.db');
    database = await openDatabase(path,version: 1,onCreate: (db, version) async{
      await db.execute('CREATE TABLE IF NOT EXISTS Tasks (city CHAR(50),theater CHAR(150),link CHAR(150),movie CHAR(50),date CHAR(20),ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP)');
    },);
    return true;
  }
  static insertData(var data,String link)async{
    establishConnection();
    await database.transaction((txn)async{
      await txn.rawInsert("INSERT INTO Tasks(city,theater,link,movie,date) VALUES ('${data[0]}','${data[1]}','$link','${data[2]}','${data[3]}')");
    });
    return await database.rawQuery('SELECT * FROM Tasks ORDER BY ts DESC LIMIT 1;');
  }
  static getAllData() async{
    await establishConnection();
    var resultset = await database.rawQuery('SELECT * FROM Tasks;');
    return resultset;
  }
  static removeAllData() async{
    await establishConnection();
    database.rawQuery('DELETE FROM Tasks;');
  }
  static removeOneRecord(key) async{
    await establishConnection();
    database.rawQuery("DELETE FROM Tasks WHERE ts='$key';");
  }
  static getSpecificRecord(key) async{
    await establishConnection();
    database.rawQuery("SELECT * FROM Tasks WHERE ts='$key';");
  }
}
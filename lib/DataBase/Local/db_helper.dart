import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper{

  static final String TABLE_NOTE="note";
  static final String COLUMN_SNO="s_no";
  static final String COLUMN_TITLE="title";
  static final String COLUMN_DESCRIPTION="description";
  //singleton class
  DBHelper._();

  //same object will be shared each time
  static DBHelper getInstances(){
    return DBHelper._();
  }

  Database? myDB;
  Future<Database> getDB() async{
    if(myDB!=null)
      {
        return myDB!;
      }
    else{
      myDB=await openDB();
      return myDB!;
    }
  }

  Future<Database> openDB() async{

    Directory appDir=await getApplicationDocumentsDirectory();
    String dbPath=join(appDir.path,"noteDB.db");

    return await openDatabase(dbPath,onCreate: (db,version){

      db.execute("create table $TABLE_NOTE($COLUMN_SNO integer primary key autoincrement,$COLUMN_TITLE text,$COLUMN_DESCRIPTION text)");
      //we can add n numbers of table here that are used in our application
    },version: 1);
  }

  Future<bool> addNote({required String newTitle,required String newDescription}) async{
    
    var db=await getDB();
    
   int rowsEffected=await db.insert(TABLE_NOTE, {
      COLUMN_TITLE:newTitle,
      COLUMN_DESCRIPTION:newDescription
    });
   return rowsEffected>0;
  }

  Future<List<Map<String,dynamic>>> getAllNote() async{

    var db=await getDB();

    List<Map<String,dynamic>> myData=await db.query(TABLE_NOTE);
    return myData;
  }
}
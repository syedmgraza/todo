import 'package:flutter/material.dart';
import 'package:offline_data_management/DataBase/Local/db_helper.dart';

import 'my_home-page.dart';



void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    DBHelper db=DBHelper.getInstances();
     return MaterialApp(
       title: 'DB Management',
       debugShowCheckedModeBanner: false,
       home: NotesApp()
     );
  }
}
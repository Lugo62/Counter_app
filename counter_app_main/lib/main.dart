import 'package:counter_app_main/count_controller.dart';
import 'package:counter_app_main/counter_home.dart';
import 'package:counter_app_main/ui2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, 
  
  home: ChangeNotifierProvider(create: (context) => CountController(),child: HomeTwo(),),));
}

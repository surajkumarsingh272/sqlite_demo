import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqfliter_demo/provider.dart';
import 'package:sqfliter_demo/screen_data.dart';

void main(){
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => ProviderClass(),)
  ],
    child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ScreenData(),
    );
  }
}


import 'package:flutter/material.dart';
import 'screens/home.dart';


class LocusCipherApp extends StatelessWidget {

  const LocusCipherApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Locus Cipher',

      theme: ThemeData(
        brightness: Brightness.dark,
      ),

      home: const HomeScreen(),

    );

  }

}
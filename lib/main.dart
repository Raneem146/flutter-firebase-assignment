import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'datascreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "1:560962490148:android:26acb2465aa002b0e42db1",
      authDomain: "YOUR_AUTH_DOMAIN" ,
      projectId:"YOUR_PROJECT_ID",
      storageBucket: "fir-3ac7d.firebasestorage.app",
      messagingSenderId: "YOUR_MESSAGING_SENDER_ID",
      appId: "YOUR_APP_ID",
      measurementId: "YOUR_MEASUREMENT_ID",

    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase Assignment',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const DataScreen(),
    );
  }
}
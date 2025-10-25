import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<String> images = [
    'assets/images/blank.jpg',
    'assets/images/kdam.jpg',
    'assets/images/kla.jpg',
    'assets/images/klok.jpg',
    'assets/images/morn.jpg',
    'assets/images/trey.jpg',
  ];

  String currentImage1 = 'assets/bongkong.jpg'; // Default image
  String currentImage2 = 'assets/bongkong.jpg'; // Default image
  String currentImage3 = 'assets/bongkong.jpg'; // Default image
  


  void changeImage() {
    final random = Random();
    setState(() {
      currentImage1 = images[random.nextInt(images.length)];
      currentImage2 = images[random.nextInt(images.length)];
      currentImage3 = images[random.nextInt(images.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dice App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('ខ្លាឃ្លោក'),
          actions: [
            IconButton(
              onPressed: () {
                print('sun');
              },
              icon: Icon(CupertinoIcons.star),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 150),
            Text('ខ្លាឃ្លោក'),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(currentImage1, width: 100, height: 100),
                SizedBox(width: 10,),
                Image.asset(currentImage2, width: 100, height: 100),
                SizedBox(width: 10,),
                Image.asset(currentImage3, width: 100, height: 100),
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: changeImage,
              child: Text('ក្រឡុក'),
            ),
          ],
        ),
      ),
    );
  }
}

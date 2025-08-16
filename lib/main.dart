import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
   Random random = Random();
   int x = 0;

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title:const Center(child: Text('Lottery App')),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           const Text('Lottery Winning number is 4'),
            Padding(
              padding: const EdgeInsets.all(50),
              child: Container(
                //margin: const EdgeInsets.symmetric(horizontal: 50),
                height: 250,
                width: 300,
                decoration: BoxDecoration(
                  color:x == 4? Colors.teal.withOpacity(.3):   Colors.grey.withOpacity(.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: x == 4?
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                   const Icon(Icons.done_all,color: Colors.green,),
                    const SizedBox(height: 20),
                    Center(child: Text('Congratulation you have won the lottery  $x\n',textAlign: TextAlign.center,))
                  ],
                ):
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                  const  Icon(Icons.error,color: Colors.redAccent,),
                   const SizedBox(height: 20),
                    Center(child: Text('Better luck next time you number is $x \ntry again ',textAlign: TextAlign.center,))
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            x = random.nextInt(10);
            setState(() {

            });
            print(x);
          },
          child:const Icon(Icons.refresh),
        ),
      ),
    );
  }
}

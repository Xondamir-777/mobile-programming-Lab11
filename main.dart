import 'package:flutter/material.dart';
import 'CustomCounter.dart';
import 'AnimationContainer.dart';
import 'AnimatedLogo.dart';
import 'GestureType.dart';
import 'A_list.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Posts App',
      initialRoute: '/',
      routes: {
        '/': (context) => PostsScreen(),
      },
    );
  }
}

class CustomTitle extends StatelessWidget {
  final String text;
  final Color bcolor;

  const CustomTitle({super.key, required this.text, required this.bcolor});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(
        text,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: bcolor,
        ),
      ),
    ],);
  }
}

class Square extends StatelessWidget {
  final Color bcolor;

  const Square({super.key, required this.bcolor});

  @override
  Widget build(BuildContext context) {
    return Container(
              decoration: BoxDecoration(
                color: bcolor,
              ),
              height: 100,
              width: 100,
            );
  }
}

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 11')),
      body: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Task 1 - 2
            // Wrap(
            //   spacing: 10,
            //   runSpacing: 10,
            //   children: [ Square(bcolor: Colors.red),
            // Square(bcolor: Colors.black),
            // Square(bcolor: Colors.blue),
            // Square(bcolor: Colors.green),
            // CustomTitle(text: 'Task 2', bcolor: Colors.amber),]),
            // SizedBox(height: 10),
            // Column(
            //   children: [
            //     Square(bcolor: Colors.blue),
            //     SizedBox(height: 10),
            //     Square(bcolor: Colors.red),
            //     SizedBox(height: 10),
            // CustomTitle(text: 'Task 2', bcolor: Colors.purple),
            //     SizedBox(height: 10),
            //     Square(bcolor: Colors.yellow),
            //   ],
            // ),
            // SizedBox(height: 10),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Square(bcolor: Colors.yellow),
            //     SizedBox(width: 10),
            //     Square(bcolor: Colors.green),
            //     SizedBox(width: 10),
            //     Square(bcolor: Colors.red),
            //     SizedBox(width: 10),
            //     Square(bcolor: Colors.blue),
            //   ],
            // ),
            // SizedBox(height: 20),

            // //Task 3 -4
            // CustomTitle(text: 'Task 3 and task 4', bcolor: Colors.red),
            // SizedBox(height: 20),

            CustomCounter(),
            // SizedBox(height: 20),
            // // //task 5
            
            // MyAnimatedBox(),
            // SizedBox(height: 10),
            // //task 6
            SizedBox(
              width: 200,
              height: 150,
              child: MyAnimatedLogo(),
              ),
            SizedBox(height: 10),
            // //task 7
            GestureType(),
            SizedBox(height: 10),
            //Task 9
            SizedBox(
              height: 200,
              child: AList(),
              ),
          ],
        ),
        
      );
  }
}
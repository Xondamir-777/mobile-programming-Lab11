import 'package:flutter/material.dart';



class MyAnimatedBox extends StatefulWidget {
  const MyAnimatedBox({super.key});

  @override
  State<MyAnimatedBox> createState() => _MyAnimatedBoxState();
}

class _MyAnimatedBoxState extends State<MyAnimatedBox> {
  bool _toggled = false;

  void _toggle(){
    setState(() => _toggled = !_toggled);
  }

  @override
  Widget build(BuildContext context) {
    final double width = _toggled ? 100 : 150;
    final double height = _toggled ? 100 : 150;
    final Color color = _toggled ? Colors.deepOrange : Colors.blue;
    final double radius = _toggled ? 40.0 : 20.0;
    final Duration duration = const Duration(seconds: 1);

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeInOut,
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
        alignment: Alignment.center,
      ),
    );
  }
}
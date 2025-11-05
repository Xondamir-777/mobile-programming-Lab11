import 'package:flutter/material.dart';

class GestureType extends StatefulWidget {
  const GestureType({super.key});

  @override
  State<GestureType> createState() => _GestureTypeState();
}

class _GestureTypeState extends State<GestureType> {
  bool _toggled = false;
  Color BackgroundColor = Colors.blue;

  void _toggle(Color cl){
    setState(() => {
      _toggled = !_toggled,
      BackgroundColor = cl
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color color = _toggled ? BackgroundColor : Colors.blue;
    final double radius = _toggled ? 40.0 : 20.0;
    final Duration duration = const Duration(seconds: 1);

    return GestureDetector(
      onTap: () => _toggle(Colors.deepOrange),
      onDoubleTap: () => _toggle(Colors.green),
      onLongPress: () => _toggle(Colors.yellow),
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeInOut,
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
        alignment: Alignment.center,
      ),
    );
  }
}
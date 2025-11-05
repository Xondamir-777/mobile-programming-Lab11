import 'package:flutter/material.dart';



class MyAnimatedLogo extends StatefulWidget {
  const MyAnimatedLogo({super.key});

  @override
  State<MyAnimatedLogo> createState() => _MyAnimatedLogoState();
}

class _MyAnimatedLogoState extends State<MyAnimatedLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(200, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation() {
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned(
                left: _animation.value.dx,
                top: _animation.value.dy,
                child: const FlutterLogo(size: 100),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: _startAnimation,
          child: const Text('Start'),
        ),
      ],
    );
  }
}
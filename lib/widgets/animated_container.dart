import 'package:flutter/material.dart';

class AnimatedContainerWidget extends StatefulWidget {
  const AnimatedContainerWidget({super.key});

  @override
  State<AnimatedContainerWidget> createState() =>
      _AnimatedContainerWidgetState();
}

class _AnimatedContainerWidgetState extends State<AnimatedContainerWidget> {
  double _height = 100;
  double _width = 100;

  void _increaseWidth() {
    setState(() {
      _width = _width >= 350 ? 100 : _width + 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              color: Colors.yellow,
              height: _height,
              width: _width,
              child: TextButton(
                onPressed: _increaseWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Tap to\nExtend'),
                    Text('${_width.toInt()} px'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

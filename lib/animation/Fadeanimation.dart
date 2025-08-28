import 'package:flutter/material.dart';

class FadeSwapExample extends StatefulWidget {
  const FadeSwapExample({super.key});

  @override
  State<FadeSwapExample> createState() => _FadeSwapExampleState();
}

class _FadeSwapExampleState extends State<FadeSwapExample> {
  bool _showFirstWidget = true;

  void _toggleWidget() {
    setState(() {
      _showFirstWidget = !_showFirstWidget;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fade Swap Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(
                milliseconds: 500,
              ), // Duration of the fade
              child:
                  _showFirstWidget
                      ? Container(
                        key: const ValueKey(
                          'first',
                        ), // Unique key for widget identity
                        width: 200,
                        height: 200,
                        color: Colors.blue,
                        child: const Center(
                          child: Text(
                            'Widget A',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                      : Container(
                        key: const ValueKey(
                          'second',
                        ), // Unique key for widget identity
                        width: 200,
                        height: 200,
                        color: Colors.green,
                        child: const Center(
                          child: Text(
                            'Widget B',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _toggleWidget,
              child: const Text('Swap Widgets'),
            ),
          ],
        ),
      ),
    );
  }
}

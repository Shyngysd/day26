import 'package:flutter/material.dart';

class OnboardingDemo extends StatefulWidget {
  const OnboardingDemo({super.key});

  @override
  State<OnboardingDemo> createState() => _OnboardingDemoState();
}

class _OnboardingDemoState extends State<OnboardingDemo> {
  final PageController _ctrl = PageController();
  double _page = 0;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() {
      setState(() => _page = _ctrl.page ?? 0);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Widget _buildPage(String title, Color color) => Container(
    color: color,
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Swipe to continue',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    ),
  );

  Widget _dot(int index) {
    final selectedness = (1 - ((_page - index).abs())).clamp(0.0, 1.0);
    final width = 8 + 16 * selectedness;
    final color = Color.lerp(Colors.white54, Colors.white, selectedness);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 6),
      width: width,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _ctrl,
            children: [
              _buildPage('Welcome', Colors.blue),
              _buildPage('Discover', Colors.green),
              _buildPage('Get started', Colors.deepPurple),
            ],
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [_dot(0), _dot(1), _dot(2)],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    if ((_page - 2).abs() < 0.1) {
                      Navigator.of(context).pop();
                    } else {
                      _ctrl.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    }
                  },
                  child: Text((_page - 2).abs() < 0.1 ? 'Done' : 'Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

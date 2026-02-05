import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieDemo extends StatefulWidget {
  const LottieDemo({super.key});

  @override
  State<LottieDemo> createState() => _LottieDemoState();
}

class _LottieDemoState extends State<LottieDemo> {
  bool _loading = true;
  bool _success = false;

  void _simulate() async {
    setState(() {
      _loading = true;
      _success = false;
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _loading = false;
      _success = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie Demo')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 180,
              height: 180,
              child: _loading
                  ? Lottie.network(
                      'https://assets10.lottiefiles.com/packages/lf20_usmfx6bp.json',
                      repeat: true,
                    )
                  : _success
                  ? Lottie.network(
                      'https://assets10.lottiefiles.com/packages/lf20_jbrw3hcz.json',
                      repeat: false,
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _simulate,
              child: const Text('Simulate loading → success'),
            ),
          ],
        ),
      ),
    );
  }
}

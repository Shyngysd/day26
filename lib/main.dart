import 'package:flutter/material.dart';
import 'demos/staggered_demo.dart';
import 'demos/hero_list_demo.dart';
import 'demos/animated_list_demo.dart';
import 'demos/lottie_demo.dart';
import 'demos/onboarding_demo.dart';
import 'demos/animated_switcher_demo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animations Demos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const DemoHome(),
    );
  }
}

class DemoHome extends StatelessWidget {
  const DemoHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animations Demos')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.timeline),
            title: const Text('Staggered (Interval)'),
            subtitle: const Text('Sequential intervals — Fade / Slide / Scale'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const StaggeredDemo())),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Hero: List → Details'),
            subtitle: const Text('Hero transition for avatar + detail fade'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const HeroListDemo())),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('AnimatedList'),
            subtitle: const Text('Insert / remove with animation'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const AnimatedListDemo())),
          ),
          ListTile(
            leading: const Icon(Icons.animation),
            title: const Text('Lottie (network animations)'),
            subtitle: const Text('Loading → Success animation demo'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const LottieDemo())),
          ),
          ListTile(
            leading: const Icon(Icons.pages),
            title: const Text('Onboarding (PageView)'),
            subtitle: const Text('3 pages with animated indicators'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const OnboardingDemo())),
          ),
          ListTile(
            leading: const Icon(Icons.flip),
            title: const Text('AnimatedSwitcher'),
            subtitle: const Text('Switch content with custom transition'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AnimatedSwitcherDemo()),
            ),
          ),
        ],
      ),
    );
  }
}

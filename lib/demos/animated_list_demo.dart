import 'package:flutter/material.dart';
import 'dart:math';

class AnimatedListDemo extends StatefulWidget {
  const AnimatedListDemo({super.key});

  @override
  State<AnimatedListDemo> createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();
  final List<int> _items = [];
  final Random _rnd = Random();

  void _add() {
    final value = _rnd.nextInt(1000);
    _items.insert(0, value);
    _listKey.currentState?.insertItem(
      0,
      duration: const Duration(milliseconds: 400),
    );
  }

  void _remove() {
    if (_items.isEmpty) return;
    final removed = _items.removeAt(0);
    _listKey.currentState?.removeItem(
      0,
      (context, animation) => SizeTransition(
        sizeFactor: animation,
        axisAlignment: 0.0,
        child: _buildTile(removed),
      ),
      duration: const Duration(milliseconds: 400),
    );
  }

  Widget _buildTile(int value) => Card(
    margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
    child: ListTile(
      leading: CircleAvatar(child: Text('${value % 100}')),
      title: Text('Value: $value'),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedList Demo')),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, animation) {
          final value = _items[index];
          return SizeTransition(
            sizeFactor: animation,
            child: _buildTile(value),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.small(
            heroTag: 'add',
            onPressed: _add,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.small(
            heroTag: 'remove',
            onPressed: _remove,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}

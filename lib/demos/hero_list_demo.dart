import 'package:flutter/material.dart';

class HeroListDemo extends StatelessWidget {
  const HeroListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(8, (i) => i + 1);
    return Scaffold(
      appBar: AppBar(title: const Text('Hero: List → Details')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final id = items[index];
          return ListTile(
            leading: Hero(
              tag: 'avatar-$id',
              child: CircleAvatar(
                radius: 26,
                backgroundColor:
                    Colors.primaries[index % Colors.primaries.length],
                child: Text('$id', style: const TextStyle(color: Colors.white)),
              ),
            ),
            title: Text('Item $id'),
            subtitle: const Text('Tap to open details with Hero'),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => ItemDetail(id: id)));
            },
          );
        },
      ),
    );
  }
}

class ItemDetail extends StatefulWidget {
  final int id;
  const ItemDetail({super.key, required this.id});

  @override
  State<ItemDetail> createState() => _ItemDetailState();
}

class _ItemDetailState extends State<ItemDetail>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    // delay detail fade a bit to let Hero complete
    Future.delayed(
      const Duration(milliseconds: 200),
      () => _controller.forward(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Hero(
            tag: 'avatar-${widget.id}',
            child: Container(
              margin: const EdgeInsets.only(top: 60),
              alignment: Alignment.center,
              child: CircleAvatar(
                radius: 80,
                backgroundColor:
                    Colors.primaries[widget.id % Colors.primaries.length],
                child: Text(
                  '${widget.id}',
                  style: const TextStyle(color: Colors.white, fontSize: 36),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          FadeTransition(
            opacity: _fade,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Title',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'This is a detail screen. Details appear with a fade after the Hero transition.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AList extends StatefulWidget {
  const AList({super.key});

  @override
  State<AList> createState() => AListState();
}

class AListState extends State<AList> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<int> _items = [];

  void _addItem() {
    final int index = _items.length;
    _items.add(index);
    _listKey.currentState!.insertItem(index, duration: const Duration(milliseconds: 400));
  }

  Widget newdItem(int item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        color: Colors.green,
        child: ListTile(
          title: Text(
            'Item $item',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
        onPressed: _addItem,
        child: const Text('Add Item'),
      ),
        Expanded(
          child: AnimatedList(
            key: _listKey,
            initialItemCount: _items.length,
          itemBuilder: (context, index, animation) {
            return newdItem(_items[index], animation);
          },
        
      ),),
      
      ],
    );
  }
}
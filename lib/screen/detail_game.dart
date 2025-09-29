import 'package:flutter/material.dart';
import 'package:kuis/data/game_store_data.dart';

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")),
      body: Column(
        children: [
          Image.network(gameList[index].imageUrls[0]),
          Text(gameList[index].name),
          Text("Review: ${gameList[index].reviewAverage}"),
          Text("Harga : ${gameList[index].price}"),
        ],
      ),
    );
  }
}

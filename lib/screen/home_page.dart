import 'package:flutter/material.dart';
import 'package:kuis/auth/login_page.dart';
import 'package:kuis/data/game_store_data.dart';
import 'package:kuis/screen/detail_game.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        actions: [
          IconButton(onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return LoginPage();
                },
              ), 
              (route) => false
            );
          }, 
          icon: Icon(Icons.logout_outlined))
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Text("Selamat Datang $username"),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16
                  ),
                  itemBuilder: (context, index) {
                    return _gameStore(context, index);
                  },
                  itemCount: gameList.length,
                ),
              )
            )
          ],
        ),
      ),
    );
  }

  Widget _gameStore(context, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return DetailPage(index: index);
        }));
      },
      child: Container(
        decoration:BoxDecoration(
          color: const Color.fromARGB(255, 209, 231, 241),
          // border: Border.all(width: 1),
          borderRadius:BorderRadius.circular(20)
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
               child: Image.network(gameList[index].imageUrls[0]),
            ),
            Text(gameList[index].name),
            Text("Review: ${gameList[index].reviewAverage}"),
            Text("Harga : ${gameList[index].price}")
          ],
        ),
      ),
    );
  }
}
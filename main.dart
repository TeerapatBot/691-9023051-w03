import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Favorite Place',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Place"),
        backgroundColor: Colors.blue,
      ),

      body: ListView(
        children: [

          Image.network(
            'https://picsum.photos/600/240',
            height: 240,
            fit: BoxFit.cover,
          ),

          const TitleSection(),

          const ButtonSection(),

          const TextSection(),

        ],
      ),
    );
  }
}
class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(24),

      child: Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: const [

                Text(
                  'Beautiful Lake',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  'Thailand',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),

              ],
            ),
          ),

          const FavoriteWidget(),

        ],
      ),
    );
  }
}
class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {

  bool isFavorite = true;

  int favoriteCount = 41;

  void toggleFavorite() {

    setState(() {

      if (isFavorite) {

        favoriteCount--;
        isFavorite = false;

      } else {

        favoriteCount++;
        isFavorite = true;

      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return Row(

      children: [

        IconButton(

          onPressed: toggleFavorite,

          icon: Icon(
            isFavorite
                ? Icons.star
                : Icons.star_border,
            color: Colors.red,
          ),

        ),

        Text("$favoriteCount"),

      ],

    );
  }
}
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  Widget buildButton(IconData icon, String label) {

    return Column(
      children: [

        Icon(icon, color: Colors.blue),

        const SizedBox(height: 8),

        Text(label),

      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Row(

      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [

        buildButton(Icons.call, "CALL"),

        buildButton(Icons.near_me, "ROUTE"),

        buildButton(Icons.share, "SHARE"),

      ],

    );
  }
}
class TextSection extends StatelessWidget {
  const TextSection({super.key});

  @override
  Widget build(BuildContext context) {

    return const Padding(

      padding: EdgeInsets.all(24),

      child: Text(
        "Beautiful Lake เป็นสถานที่ท่องเที่ยวที่มีบรรยากาศเงียบสงบ "
            "เหมาะสำหรับการพักผ่อน ชมวิวธรรมชาติ และทำกิจกรรมกลางแจ้ง "
            "ผู้ใช้สามารถกดปุ่ม Favorite เพื่อเพิ่มหรือลดจำนวนผู้ที่ชื่นชอบสถานที่แห่งนี้ได้",
        textAlign: TextAlign.justify,
      ),

    );
  }
}

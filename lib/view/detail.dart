import 'package:flutter/material.dart';
import 'package:game_app/model/detailgame.dart';
import 'package:game_app/viewmodel/fetchgame.dart';
import 'package:readmore/readmore.dart';

class Detail extends StatelessWidget {
  final int gameTerpilih;
  const Detail({super.key, required this.gameTerpilih});

  // ambil data dari API
  Future<DetailGame> fetchData() async {
    final jsonData = await fetchDataFromAPI(gameTerpilih);
    return DetailGame.fromJson(Map<String, dynamic>.from(jsonData));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade400,
      body: FutureBuilder<DetailGame>(
        future: fetchData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('Data tidak tersedia'));
          }

          final game = snapshot.data!;
          return ListView(
            children: [
              // HEADER GAMBAR + TOMBOL BACK
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ),
                    child: Image.network(
                      game.thumbnail,
                      fit: BoxFit.cover,
                      height: 300,
                      width: double.infinity,
                    ),
                  ),
                  Positioned(
                    top: 25,
                    left: 10,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // JUDUL GAME
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
                child: Text(
                  game.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),

              // GENRE & PLATFORM
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                child: Text(
                  '${game.genre} • ${game.platform}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ),

              // MINIMUM SYSTEM REQUIREMENTS
              if (game.minimumSystemRequirements != null) ...[
                Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Minimum System Requirements',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _requirementRow(
                          'OS', game.minimumSystemRequirements!.os ?? '-'),
                      _requirementRow('Processor',
                          game.minimumSystemRequirements!.processor ?? '-'),
                      _requirementRow('Memory',
                          game.minimumSystemRequirements!.memory ?? '-'),
                      _requirementRow('Graphics',
                          game.minimumSystemRequirements!.graphics ?? '-'),
                      _requirementRow('Storage',
                          game.minimumSystemRequirements!.storage ?? '-'),
                    ],
                  ),
                ),
              ],

              // SCREENSHOTS
              if (game.screenshots != null && game.screenshots!.isNotEmpty)
                SizedBox(
                  height: 200,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    scrollDirection: Axis.horizontal,
                    itemCount: game.screenshots!.length,
                    separatorBuilder: (context, _) =>
                        const SizedBox(width: 15),
                    itemBuilder: (context, index) => _itemList(
                      game.screenshots![index].image,
                    ),
                  ),
                ),

              // DESKRIPSI (PASTI TAMPIL)
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: ReadMoreText(
                  game.description.isNotEmpty
                      ? game.description
                      : 'Deskripsi tidak tersedia.',
                  trimLines: 4,
                  trimCollapsedText: '...more',
                  trimExpandedText: ' less',
                  moreStyle: TextStyle(
                      color: Colors.amberAccent.shade700,
                      fontWeight: FontWeight.bold),
                  lessStyle: TextStyle(
                      color: Colors.amberAccent.shade700,
                      fontWeight: FontWeight.bold),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87.withOpacity(0.9),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// Widget tambahan di luar class Detail
Widget _itemList(String url) {
  return SizedBox(
    width: 250,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.network(url, fit: BoxFit.cover),
    ),
  );
}

Widget _requirementRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: Text('$title:')),
        Expanded(flex: 8, child: Text(value)),
      ],
    ),
  );
}

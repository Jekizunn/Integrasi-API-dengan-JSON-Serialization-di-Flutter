class Game {
  final int id;
  final String title;
  final String thumbnail;
  final String genre;

  Game({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.genre,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      genre: json['genre'],
    );
  }
}
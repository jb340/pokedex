class Pokemon {
  final String name;
  final String url;
  final String id;

  Pokemon({required this.name, required this.url, required this.id});

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    String url = json['url'];
    String id = url.split('/')[url.split('/').length - 2];

    return Pokemon(name: json['name'], url: url, id: id);
  }
}

class Pokemon {
  final String name;
  final String imageUrl;

  Pokemon({required this.name, required this.imageUrl});

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    // API trả về url có dạng: https://pokeapi.co/api/v2/pokemon/1/
    final String url = json['url'];
    final List<String> segments = url.split('/');
    final String id = segments[segments.length - 2]; // Lấy số ID

    // Link lấy ảnh artwork chuẩn của Pokémon
    final String imageUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

    return Pokemon(
      // Viết hoa chữ cái đầu cho đẹp
      name: json['name'].toString().replaceFirst(
        json['name'][0],
        json['name'][0].toUpperCase(),
      ),
      imageUrl: imageUrl,
    );
  }
}

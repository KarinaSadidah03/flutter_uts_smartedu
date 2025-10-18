class ModelPegawai {
  final int id;
  final String name;
  final String position;
  final String phone;
  final String email;
  final String address;

  ModelPegawai({
    required this.id,
    required this.name,
    required this.position,
    this.phone = '',
    this.email = '',
    this.address = '',
  });

  factory ModelPegawai.fromJson(Map<String, dynamic> json) {
    return ModelPegawai(
      id: int.parse(json['id'].toString()),
      name: json['name'] ?? '',
      position: json['position'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
    );
  }
}

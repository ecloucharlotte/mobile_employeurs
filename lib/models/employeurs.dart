// lib/models/employee.dart
class Employee {
  final int id;
  final String nom;
  final String prenom;
  final String email;
  final String? telephone;
  final String? poste;
  final String? dateEmbauche;
  final String? photo;
  String? photoUrl;

  Employee({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    this.telephone,
    this.poste,
    this.dateEmbauche,
    this.photo,
    this.photoUrl,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      email: json['email'],
      telephone: json['telephone'],
      poste: json['poste'],
      dateEmbauche: json['date_embauche'],
      photo: json['photo'],
    );
  }

  String get fullName => '$prenom $nom';
  
  String get initials {
    String first = prenom.isNotEmpty ? prenom[0] : '';
    String last = nom.isNotEmpty ? nom[0] : '';
    return first + last;
  }
}
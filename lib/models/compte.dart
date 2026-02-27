class Compte {
  final String idCompte;
  final String email;
  String password;
  DateTime derniereSynchro;
  bool isActive;
  bool biometricEnabled;
  String? encryptionKey;

  Compte({
    required this.idCompte,
    required this.email,
    required this.password,
    required this.derniereSynchro,
    this.isActive = true,
    this.biometricEnabled = false,
    this.encryptionKey,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_compte': idCompte,
      'email': email,
      'password': password,
      'derniere_synchro': derniereSynchro.toIso8601String(),
      'is_active': isActive ? 1 : 0,
      'biometric_enabled': biometricEnabled ? 1 : 0,
      'encryption_key': encryptionKey,
    };
  }

  factory Compte.fromMap(Map<String, dynamic> map) {
    return Compte(
      idCompte: map['id_compte'],
      email: map['email'],
      password: map['password'],
      derniereSynchro: DateTime.parse(map['derniere_synchro']),
      isActive: map['is_active'] == 1,
      biometricEnabled: map['biometric_enabled'] == 1,
      encryptionKey: map['encryption_key'],
    );
  }
}
import 'package:encrypt/encrypt.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EncryptionService {
  static final EncryptionService _instance = EncryptionService._internal();
  factory EncryptionService() => _instance;
  EncryptionService._internal();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<String> generateKeyForCompte(String idCompte) async {
    final key = Key.fromSecureRandom(32);
    final keyBase64 = key.base64;
    await _secureStorage.write(key: 'encryption_key_$idCompte', value: keyBase64);
    return keyBase64;
  }

  Future<Key?> getKeyForCompte(String idCompte) async {
    final keyString = await _secureStorage.read(key: 'encryption_key_$idCompte');
    if (keyString == null) return null;
    return Key.fromBase64(keyString);
  }

  Future<String> encryptNoteForCompte(String content, String idCompte) async {
    final key = await getKeyForCompte(idCompte);
    if (key == null) throw Exception('Clé non trouvée');

    final iv = IV.fromSecureRandom(16);
    final encrypter = Encrypter(AES(key));
    final encrypted = encrypter.encrypt(content, iv: iv);
    
    return '${iv.base64}:${encrypted.base64}';
  }

  Future<String> decryptNoteForCompte(String encryptedData, String idCompte) async {
    final key = await getKeyForCompte(idCompte);
    if (key == null) throw Exception('Clé non trouvée');

    final parts = encryptedData.split(':');
    if (parts.length != 2) throw Exception('Format invalide');

    final iv = IV.fromBase64(parts[0]);
    final encryptedContent = parts[1];

    final encrypter = Encrypter(AES(key));
    return encrypter.decrypt64(encryptedContent, iv: iv);
  }

  Future<void> deleteKeyForCompte(String idCompte) async {
    await _secureStorage.delete(key: 'encryption_key_$idCompte');
  }
}
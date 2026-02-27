import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'compte.dart';
import 'encryption_service.dart';
import 'secure_storage_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final SecureStorageService _secureStorage = SecureStorageService();
  final EncryptionService _encryption = EncryptionService();
  
  Compte? _currentCompte;
  Compte? get currentCompte => _currentCompte;

  Future<Compte?> signInWithGoogle() async {
    try {
      final user = await _googleSignIn.signIn();
      if (user != null) {
        final compte = Compte(
          idCompte: user.id,
          email: user.email,
          password: '',
          derniereSynchro: DateTime.now(),
          isActive: true,
          biometricEnabled: false,
          encryptionKey: await _encryption.generateKeyForCompte(user.id),
        );
        
        _currentCompte = compte;
        await _secureStorage.write('last_user', compte.idCompte);
        
        return compte;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    _currentCompte = null;
    await _secureStorage.delete('last_user');
  }

  String? getCurrentUserId() {
    return _currentCompte?.idCompte;
  }
}
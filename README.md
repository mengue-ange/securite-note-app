# Module sécurité - Application de notes

## Fonctionnalités
- Authentification Google
- Chiffrement AES-256 des notes (clé unique par utilisateur)
- Protection biométrique (empreinte / Face ID)
- Stockage sécurisé des clés

## Fichiers fournis

## Dépendances à ajouter
```yaml
dependencies:
  google_sign_in: ^6.1.5
  local_auth: ^2.1.7
  flutter_secure_storage: ^9.0.0
  encrypt: ^5.0.3
  pointycastle: ^3.7.3

lib/
├── models/
│ └── compte.dart
└── services/
├── auth_service.dart
├── encryption_service.dart
├── biometric_service.dart
└── secure_storage_service.dart


## Dépendances à ajouter
```yaml
dependencies:
  google_sign_in: ^6.1.5
  local_auth: ^2.1.7
  flutter_secure_storage: ^9.0.0
  encrypt: ^5.0.3
  pointycastle: ^3.7.3

## utilisation

final auth = AuthService();
final encryption = EncryptionService();

// Connexion
final compte = await auth.signInWithGoogle();

// Chiffrer
String encrypted = await encryption.encryptNoteForCompte("Mon texte", compte.idCompte);

// Déchiffrer
String decrypted = await encryption.decryptNoteForCompte(encrypted, compte.idCompte);


### 4.3 Enregistrez le fichier :
- Appuyez sur **Ctrl+S** (ou Fichier > Enregistrer)
- **Fermez** le Bloc-notes

### 4.4 Vérifiez que le fichier est créé :
```powershell
dir

import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload une photo de profil (mobile et web) et retourne l’URL de téléchargement.
  Future<String> uploadProfilePhoto(
    String userId,
    Uint8List bytes, {
    String contentType = 'image/jpeg',
  }) async {
    try {
      final ref = _storage.ref().child('profiles/$userId/photo.jpg');
      final task = await ref.putData(
        bytes,
        SettableMetadata(contentType: contentType),
      );
      return await task.ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw Exception('Erreur upload (${e.code}): ${e.message}');
    }
  }

  /// Supprime la photo de profil dans Storage.
  Future<void> deleteProfilePhoto(String userId) async {
    try {
      await _storage.ref().child('profiles/$userId/photo.jpg').delete();
    } catch (_) {
      // Ignorer si le fichier n’existe pas
    }
  }
}

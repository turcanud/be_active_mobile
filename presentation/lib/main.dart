import 'package:di/di.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'entrypoint.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Future<void> initializeDefault() async {
    // FirebaseApp app = await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    // print('Initialized default app $app');
  }

  final getIt = GetIt.instance;
  await initDi(get: getIt);
  runApp(Entrypoint());
}

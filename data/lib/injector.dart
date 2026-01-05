import 'package:common/app_mode.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injector.config.dart';

@InjectableInit()
Future<GetIt> configureDependencies(GetIt get) async {
  AppMode.initConfigs();
  return get.init();
}

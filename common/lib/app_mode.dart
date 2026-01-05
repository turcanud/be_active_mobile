enum Mode { dev, test, release }

class AppMode {
  static const Mode mode = Mode.dev;
  static void initConfigs() {}
}

// import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

void consoleLog(dynamic data) {
  final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
  pattern.allMatches(data.toString()).forEach((match) => print(match.group(0)));
}

/// Global logger instance with pretty printing
/// Usage:
/// - customLogger.d('Debug message');
/// - customLogger.i('Info message');
/// - customLogger.w('Warning message');
/// - customLogger.e('Error message', error: error, stackTrace: stackTrace);
var prettyLogger = Logger(
  // filter: kDebugMode ? DevelopmentFilter() : ProductionFilter(),
  printer: PrettyPrinter(
    methodCount: 1, // Number of method calls to be displayed
    errorMethodCount: 2, // Number of method calls if stacktrace is provided
    lineLength: 120, // Width of the output
    colors: true, // Colorful log messages
    printEmojis: true, // Print an emoji for each log message
    // dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
  ),
  output: ConsoleOutput(),
);

/// Create a custom logger with specific configuration
///
/// Usage:
/// ```dart
/// // Simple log without stack trace
/// getLogger(methodCount: 0).d('Simple message');
///
/// // Custom method count
/// getLogger(methodCount: 3).d('Message with 3 stack trace lines');
///
/// // Disable emojis and colors
/// getLogger(printEmojis: false, colors: false).i('Plain message');
///
/// // Custom line length for wide output
/// getLogger(lineLength: 200).d('Wide message');
/// ```
Logger customLogger({
  int? methodCount,
  int? errorMethodCount,
  int? lineLength,
  bool? colors,
  bool? printEmojis,
  LogFilter? filter,
}) {
  return Logger(
    // filter: filter ?? (kDebugMode ? DevelopmentFilter() : ProductionFilter()),
    printer: PrettyPrinter(
      methodCount: methodCount ?? 1,
      errorMethodCount: errorMethodCount ?? 2,
      lineLength: lineLength ?? 120,
      colors: colors ?? true,
      printEmojis: printEmojis ?? true,
    ),
    output: ConsoleOutput(),
  );

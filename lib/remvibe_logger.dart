
class RemvibeLogger {
  static bool isService = false;
  
  static String dateToString() {
    var dt = DateTime.now();
    return "${dt.year.toString().padLeft(4, '0')}:${dt.month.toString().padLeft(2, '0')}:${dt.day.toString().padLeft(2, '0')}";
  }

  static String timeToString() {
    var dt = DateTime.now();
    return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}";
  }

  static final String printColorRed = '\u001b[31m';
  static final String printColorGreen = '\u001b[32m';
  static final String printColorYellow = '\u001b[33m';
  static final String printColorBlue = '\u001b[34m';
  static final String printEndColor = '\u001b[0m';

  static String _lastLogText = '';
  static Future<void> printToConsole(Object? object) async {
    if(!isService && RemvibeLogger._lastLogText != "$object") {
      RemvibeLogger._lastLogText = "$object";
      RemvibeLogger.printToConsoleSync(object);
    }
  }
  
  static bool _printingToConsole = false;
  static void printToConsoleSync(Object? object) {
    RemvibeLogger._printingToConsole = true;
    print(object);
    RemvibeLogger._printingToConsole = false;
  }
  
  static Future<void> log(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("[${timeToString()}] $object");
    }
  }
  static Future<void> logError(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("$printColorRed[${timeToString()}] $object$printEndColor");
    }
  }
  static Future<void> logSuccess(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("$printColorGreen[${timeToString()}] $object$printEndColor");
    }
  }
  static Future<void> logWarning(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("$printColorYellow[${timeToString()}] $object$printEndColor");
    }
  }


  static Future<void> logRaw(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole(object);
    }
  }
  static Future<void> logRawError(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("$printColorRed$object$printEndColor");
    }
  }
  static Future<void> logRawSuccess(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("$printColorGreen$object$printEndColor");
    }
  }
  static Future<void> logRawWarning(Object? object) async {
    if(!isService) {
      RemvibeLogger.printToConsole("$printColorYellow$object$printEndColor");
    }
  }

}
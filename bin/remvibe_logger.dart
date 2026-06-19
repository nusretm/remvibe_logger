import 'package:remvibe_logger/remvibe_logger.dart';

void main(List<String> arguments) {
  RemvibeLogger.log("Test 1");
  RemvibeLogger.logRaw("Test 5");

  RemvibeLogger.logWarning("Test 2");
  RemvibeLogger.logRawWarning("Test 6");
  
  RemvibeLogger.logSuccess("Test 3");
  RemvibeLogger.logRawSuccess("Test 7");
  
  RemvibeLogger.logError("Test 4");
  RemvibeLogger.logRawError("Test 8");
}

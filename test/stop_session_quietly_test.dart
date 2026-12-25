import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindbend_gemini_live_audio/mindbend_gemini_live_audio.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel channel =
      MethodChannel('mindbend_gemini_live_audio/methods');
  final List<MethodCall> calls = <MethodCall>[];

  setUp(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return null;
    });
  });

  test('stopSession is sent as before: other apps are told to play on',
      () async {
    await MindbendGeminiLiveAudio().stopSession();
    expect(calls.single.method, 'stopSession');
    expect(calls.single.arguments, isNull);
  });

  test('stopSessionQuietly asks the phone not to tell other apps', () async {
    await MindbendGeminiLiveAudio().stopSessionQuietly();
    expect(calls.single.method, 'stopSession');
    expect(calls.single.arguments, <String, Object>{'tellOtherApps': false});
  });
}

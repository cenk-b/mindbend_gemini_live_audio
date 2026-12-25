import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindbend_gemini_live_audio/mindbend_gemini_live_audio.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel channel =
      MethodChannel('mindbend_gemini_live_audio/methods');

  void answer(Future<Object?> Function(MethodCall call) handler) =>
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, handler);

  test('sessionFacts passes on what the phone says', () async {
    answer((call) async => call.method == 'sessionFacts'
        ? <String, Object>{'category': 'x', 'otherAudioPlaying': true}
        : null);
    expect(await MindbendGeminiLiveAudio().sessionFacts(),
        <String, Object?>{'category': 'x', 'otherAudioPlaying': true});
  });

  test('a phone that has nothing to say gives null', () async {
    answer((call) async => null);
    expect(await MindbendGeminiLiveAudio().sessionFacts(), isNull);
  });
}

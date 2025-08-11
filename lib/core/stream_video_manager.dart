import 'package:stream_video_flutter/stream_video_flutter.dart';

class StreamVideoManager {
  static final StreamVideoManager _instance = StreamVideoManager._internal();

  factory StreamVideoManager() => _instance;

  StreamVideoManager._internal();

  StreamVideo? client;

  Future<void> initialize(String apiKey, String userId, String userToken) async {
    if (client == null) {
      client = StreamVideo(
        apiKey,
        user: User.regular(userId: userId, name: userId),
        userToken: userToken,
      );
    }
  }

  Future<void> dispose() async {
    if (client != null) {
      await client!.dispose();
      client = null;
    }
  }
}

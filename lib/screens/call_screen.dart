import 'package:flutter/material.dart';
import 'package:stream_video_flutter/stream_video_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_call_app/core/stream_video_manager.dart';

class CallScreen extends StatefulWidget {
  final String apiKey;
  final String roomId;
  final String userId;

  const CallScreen({
    super.key,
    required this.apiKey,
    required this.roomId,
    required this.userId,
  });

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  final StreamVideoManager manager = StreamVideoManager();
  Call? _call;
  bool _isJoining = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeCall();
  }

  Future<void> _initializeCall() async {
    try {
      final permissions = await [
        Permission.camera,
        Permission.microphone,
      ].request();

      if (permissions[Permission.camera] != PermissionStatus.granted ||
          permissions[Permission.microphone] != PermissionStatus.granted) {
        throw Exception('Camera and microphone permissions are required.');
      }

      await manager.initialize(
        widget.apiKey,
        widget.userId,
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdC11c2VyIn0.eITeSJ3TQWJYw1Eu8GOTSOFBEYbBuGAnwaW0jK8jOlA',
      );

      if (_call != null) {
        await _call!.leave();
        _call = null;
      }

      _call = manager.client!.makeCall(
        callType: StreamCallType.defaultType(),
        id: widget.roomId,
      );

      await _call!.getOrCreate();

      setState(() {
        _isJoining = false;
        _errorMessage = null;
      });

      await _call!.join();
    } catch (e) {
      setState(() {
        _isJoining = false;
        _errorMessage = e.toString();
      });
    }
  }

  Future<void> _endCall() async {
    if (_call != null) {
        await _call!.leave();
      _call = null;
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _call?.leave();
    _call = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isJoining || (_call == null && _errorMessage == null)) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Video Call'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Joining call...'),
            ],
          ),
        ),
      );
    }

    if (_errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Video Call Error'),
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                const Text(
                  'Failed to join call:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(_errorMessage!, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _errorMessage = null;
                      _isJoining = true;
                    });
                    _initializeCall();
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        color: Colors.black,
        child: StreamCallContainer(
          call: _call!,
          onBackPressed: _endCall,
          onLeaveCallTap: _endCall,
        ),
      ),
    );
  }
}

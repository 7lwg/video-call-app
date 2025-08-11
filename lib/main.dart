// // // import 'package:flutter/material.dart';
// // // import 'package:stream_video_flutter/stream_video_flutter.dart';
// // // import 'package:permission_handler/permission_handler.dart';

// // // Future<void> main() async {
// // //   WidgetsFlutterBinding.ensureInitialized();
// // //   runApp(const MyApp());
// // // }

// // // class MyApp extends StatelessWidget {
// // //   const MyApp({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       debugShowCheckedModeBanner: false,
// // //       title: 'Video Call App',
// // //       theme: ThemeData(
// // //         primarySwatch: Colors.blue,
// // //       ),
// // //       home: const HomeScreen(),
// // //     );
// // //   }
// // // }

// // // class HomeScreen extends StatelessWidget {
// // //   const HomeScreen({super.key});

// // //   static const _apiKey = 'kfrkdcpzcajj';
// // //   static const _roomId = 'test-room';

// // //   String _getRandomUserId() {
// // //     return 'test-user';
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: const Text('Video Call App'),
// // //         backgroundColor: Colors.blue,
// // //         foregroundColor: Colors.white,
// // //       ),
// // //       body: Center(
// // //         child: Padding(
// // //           padding: const EdgeInsets.all(32.0),
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               Icon(
// // //                 Icons.video_call,
// // //                 size: 100,
// // //                 color: Colors.blue[600],
// // //               ),
// // //               const SizedBox(height: 24),
// // //               const Text(
// // //                 'Welcome to Video Call App',
// // //                 style: TextStyle(
// // //                   fontSize: 24,
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //                 textAlign: TextAlign.center,
// // //               ),
// // //               const SizedBox(height: 16),
// // //               const Text(
// // //                 'Connect with others in the test room',
// // //                 style: TextStyle(
// // //                   fontSize: 16,
// // //                   color: Colors.grey,
// // //                 ),
// // //                 textAlign: TextAlign.center,
// // //               ),
// // //               const SizedBox(height: 32),
// // //               ElevatedButton.icon(
// // //                 onPressed: () {
// // //                   Navigator.of(context).push(
// // //                     MaterialPageRoute(
// // //                       builder: (context) => CallScreen(
// // //                         apiKey: _apiKey,
// // //                         roomId: _roomId,
// // //                         userId: _getRandomUserId(),
// // //                       ),
// // //                     ),
// // //                   );
// // //                 },
// // //                 icon: const Icon(Icons.videocam),
// // //                 label: const Text('Join Video Call'),
// // //                 style: ElevatedButton.styleFrom(
// // //                   backgroundColor: Colors.blue,
// // //                   foregroundColor: Colors.white,
// // //                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
// // //                   textStyle: const TextStyle(fontSize: 18),
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 16),
// // //               const Text(
// // //                 'Room: $_roomId',
// // //                 style: TextStyle(
// // //                   fontSize: 14,
// // //                   color: Colors.grey,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // class CallScreen extends StatefulWidget {
// // //   final String apiKey;
// // //   final String roomId;
// // //   final String userId;

// // //   const CallScreen({
// // //     super.key,
// // //     required this.apiKey,
// // //     required this.roomId,
// // //     required this.userId,
// // //   });

// // //   @override
// // //   State<CallScreen> createState() => _CallScreenState();
// // // }

// // // class _CallScreenState extends State<CallScreen> {
// // //   StreamVideo? _client;
// // //   Call? _call;
// // //   bool _isJoining = true;
// // //   String? _errorMessage;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _initializeCall();
// // //   }

// // //   Future<void> _initializeCall() async {
// // //     try {
// // //       debugPrint('Initializing call with API key: ${widget.apiKey}');
// // //       debugPrint('User ID: ${widget.userId}');
// // //       debugPrint('Room ID: ${widget.roomId}');

// // //       // Request camera and microphone permissions
// // //       debugPrint('Requesting permissions...');
// // //       Map<Permission, PermissionStatus> permissions = await [
// // //         Permission.camera,
// // //         Permission.microphone,
// // //       ].request();
      
// // //       debugPrint('Camera permission: ${permissions[Permission.camera]}');
// // //       debugPrint('Microphone permission: ${permissions[Permission.microphone]}');

// // //       // Initialize the client with development userToken
// // //       _client = StreamVideo(
// // //         widget.apiKey,
// // //         user: User.regular(userId: widget.userId, name: widget.userId),
// // //         userToken: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdC11c2VyIn0.eITeSJ3TQWJYw1Eu8GOTSOFBEYbBuGAnwaW0jK8jOlA',
// // //       );

// // //       debugPrint('Client initialized successfully');

// // //       // Create or join the call
// // //       _call = _client!.makeCall(callType: StreamCallType.defaultType(), id: widget.roomId);
// // //       debugPrint('Call created, attempting to join...');
      
// // //       await _call!.getOrCreate();
// // //       debugPrint('Call getOrCreate completed');
      
// // //       // Show UI immediately after getOrCreate, then join in background
// // //       setState(() {
// // //         _isJoining = false;
// // //       });
      
// // //       // Join the call in background
// // //       _call!.join().then((_) {
// // //         debugPrint('Successfully joined call');
// // //       }).catchError((e) {
// // //         debugPrint('Error joining call: $e');
// // //       });

// // //     } catch (e, stackTrace) {
// // //       debugPrint('Error initializing call: $e');
// // //       debugPrint('Stack trace: $stackTrace');
// // //       setState(() {
// // //         _isJoining = false;
// // //         _errorMessage = e.toString();
// // //       });
// // //     }
// // //   }

// // //   Future<void> _endCall() async {
// // //     if (_call != null) {
// // //       await _call!.leave();
// // //     }
// // //     if (mounted) {
// // //       Navigator.of(context).pop();
// // //     }
// // //   }

// // //   @override
// // //   void dispose() {
// // //     _call?.leave();
// // //     super.dispose();
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     if (_isJoining || (_call == null && _errorMessage == null)) {
// // //       return Scaffold(
// // //         appBar: AppBar(
// // //           title: const Text('Video Call'),
// // //           backgroundColor: Colors.blue,
// // //           foregroundColor: Colors.white,
// // //         ),
// // //         body: const Center(
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               CircularProgressIndicator(),
// // //               SizedBox(height: 16),
// // //               Text('Joining call...'),
// // //             ],
// // //           ),
// // //         ),
// // //       );
// // //     }

// // //     if (_errorMessage != null) {
// // //       return Scaffold(
// // //         appBar: AppBar(
// // //           title: const Text('Video Call Error'),
// // //           backgroundColor: Colors.red,
// // //           foregroundColor: Colors.white,
// // //         ),
// // //         body: Center(
// // //           child: Padding(
// // //             padding: const EdgeInsets.all(16.0),
// // //             child: Column(
// // //               mainAxisAlignment: MainAxisAlignment.center,
// // //               children: [
// // //                 const Icon(Icons.error, size: 64, color: Colors.red),
// // //                 const SizedBox(height: 16),
// // //                 const Text('Failed to join call:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// // //                 const SizedBox(height: 8),
// // //                 Text(_errorMessage!, textAlign: TextAlign.center),
// // //                 const SizedBox(height: 16),
// // //                 ElevatedButton(
// // //                   onPressed: () {
// // //                     setState(() {
// // //                       _errorMessage = null;
// // //                       _isJoining = true;
// // //                     });
// // //                     _initializeCall();
// // //                   },
// // //                   child: const Text('Retry'),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ),
// // //       );
// // //     }

// // //     return Scaffold(
// // //       // appBar: AppBar(
// // //       //   title: Text('Room: ${widget.roomId} - User: ${widget.userId}'),
// // //       //   backgroundColor: Colors.blue,
// // //       //   foregroundColor: Colors.white,
// // //       //   actions: [
// // //       //     IconButton(
// // //       //       onPressed: _endCall,
// // //       //       icon: const Icon(Icons.call_end),
// // //       //       tooltip: 'End Call',
// // //       //     ),
// // //       //   ],
// // //       // ),
// // //       body: Container(
// // //         color: Colors.black,
// // //         child: 
// // //         StreamCallContainer(
// // //           onBackPressed: (){debugPrint('test test back button');},
// // //         onCancelCallTap: (){debugPrint('test test cancel button');},
// // //         onLeaveCallTap: _endCall,
// // //         onDeclineCallTap: (){debugPrint('test test Decline button');},
// // //           call: _call!,
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }




// // import 'package:flutter/material.dart';
// // import 'package:stream_video_flutter/stream_video_flutter.dart';
// // import 'package:permission_handler/permission_handler.dart';

// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'Video Call App',
// //       theme: ThemeData(
// //         primarySwatch: Colors.blue,
// //       ),
// //       home: const HomeScreen(),
// //     );
// //   }
// // }

// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   static const _apiKey = 'kfrkdcpzcajj';
// //   static const _roomId = 'test-room';

// //   String _getRandomUserId() {
// //     return 'test-user';
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Video Call App'),
// //         backgroundColor: Colors.blue,
// //         foregroundColor: Colors.white,
// //       ),
// //       body: Center(
// //         child: Padding(
// //           padding: const EdgeInsets.all(32.0),
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Icon(
// //                 Icons.video_call,
// //                 size: 100,
// //                 color: Colors.blue[600],
// //               ),
// //               const SizedBox(height: 24),
// //               const Text(
// //                 'Welcome to Video Call App',
// //                 style: TextStyle(
// //                   fontSize: 24,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //                 textAlign: TextAlign.center,
// //               ),
// //               const SizedBox(height: 16),
// //               const Text(
// //                 'Connect with others in the test room',
// //                 style: TextStyle(
// //                   fontSize: 16,
// //                   color: Colors.grey,
// //                 ),
// //                 textAlign: TextAlign.center,
// //               ),
// //               const SizedBox(height: 32),
// //               ElevatedButton.icon(
// //                 onPressed: () {
// //                   Navigator.of(context).push(
// //                     MaterialPageRoute(
// //                       builder: (context) => CallScreen(
// //                         apiKey: _apiKey,
// //                         roomId: _roomId,
// //                         userId: _getRandomUserId(),
// //                       ),
// //                     ),
// //                   );
// //                 },
// //                 icon: const Icon(Icons.videocam),
// //                 label: const Text('Join Video Call'),
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.blue,
// //                   foregroundColor: Colors.white,
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
// //                   textStyle: const TextStyle(fontSize: 18),
// //                 ),
// //               ),
// //               const SizedBox(height: 16),
// //               const Text(
// //                 'Room: $_roomId',
// //                 style: TextStyle(
// //                   fontSize: 14,
// //                   color: Colors.grey,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class CallScreen extends StatefulWidget {
// //   final String apiKey;
// //   final String roomId;
// //   final String userId;

// //   const CallScreen({
// //     super.key,
// //     required this.apiKey,
// //     required this.roomId,
// //     required this.userId,
// //   });

// //   @override
// //   State<CallScreen> createState() => _CallScreenState();
// // }

// // class _CallScreenState extends State<CallScreen> {
// //   StreamVideo? _client;
// //   Call? _call;
// //   bool _isJoining = true;
// //   String? _errorMessage;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeCall();
// //   }

// //   // Future<void> _disposeCallAndClient() async {
// //   //   if (_call != null) {
// //   //     try {
// //   //       await _call!.leave();
// //   //     } catch (_) {}
// //   //     _call = null;
// //   //   }
// //   //   if (_client != null) {
// //   //     try {
// //   //       await _client!.dispose();
// //   //     } catch (_) {}
// //   //     _client = null;
// //   //   }
// //   // }

// //   Future<void> _disposeCallAndClient() async {
// //   if (_call != null) {
// //     try {
// //       // Leave the call and wait for it to finish
// //       await _call!.leave();
// //     } catch (e) {
// //       debugPrint('Error leaving call: $e');
// //     }
// //     _call = null;
// //   }

// //   if (_client != null) {
// //     try {
// //       // Dispose the client and wait for completion
// //       await _client!.dispose();
// //     } catch (e) {
// //       debugPrint('Error disposing client: $e');
// //     }
// //     _client = null;
// //   }
// // }


// //   Future<void> _initializeCall() async {
// //     try {
// //       // Clean up previous call/client if any
// //       await _disposeCallAndClient();

// //       // Request camera and microphone permissions
// //       Map<Permission, PermissionStatus> permissions = await [
// //         Permission.camera,
// //         Permission.microphone,
// //       ].request();

// //       if (permissions[Permission.camera] != PermissionStatus.granted ||
// //           permissions[Permission.microphone] != PermissionStatus.granted) {
// //         throw Exception('Camera and microphone permissions are required.');
// //       }

// //       // Initialize client
// //       _client = StreamVideo(
// //         widget.apiKey,
// //         user: User.regular(userId: widget.userId, name: widget.userId),
// //         userToken:
// //             'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdC11c2VyIn0.eITeSJ3TQWJYw1Eu8GOTSOFBEYbBuGAnwaW0jK8jOlA',
// //       );

// //       // Create call object
// //       _call = _client!.makeCall(
// //         callType: StreamCallType.defaultType(),
// //         id: widget.roomId,
// //       );

// //       // Create or get existing call on the server
// //       await _call!.getOrCreate();

// //       setState(() {
// //         _isJoining = false;
// //         _errorMessage = null;
// //       });

// //       // Join the call asynchronously
// //       await _call!.join();
// //     } catch (e, st) {
// //       debugPrint('Error initializing call: $e');
// //       debugPrint('Stack trace: $st');
// //       setState(() {
// //         _isJoining = false;
// //         _errorMessage = e.toString();
// //       });
// //     }
// //   }

// //   // Future<void> _endCall() async {
// //   //   await _disposeCallAndClient();
// //   //   if (mounted) Navigator.of(context).pop();
// //   // }
// //   Future<void> _endCall() async {
// //   await _disposeCallAndClient();
// //   if (mounted) {
// //     Navigator.of(context).popUntil((route) => route.isFirst);
// //   }
// // }


// //   @override
// //   void dispose() {
// //     _disposeCallAndClient();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     if (_isJoining || (_call == null && _errorMessage == null)) {
// //       return Scaffold(
// //         appBar: AppBar(
// //           title: const Text('Video Call'),
// //           backgroundColor: Colors.blue,
// //           foregroundColor: Colors.white,
// //         ),
// //         body: const Center(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               CircularProgressIndicator(),
// //               SizedBox(height: 16),
// //               Text('Joining call...'),
// //             ],
// //           ),
// //         ),
// //       );
// //     }

// //     if (_errorMessage != null) {
// //       return Scaffold(
// //         appBar: AppBar(
// //           title: const Text('Video Call Error'),
// //           backgroundColor: Colors.red,
// //           foregroundColor: Colors.white,
// //         ),
// //         body: Center(
// //           child: Padding(
// //             padding: const EdgeInsets.all(16.0),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 const Icon(Icons.error, size: 64, color: Colors.red),
// //                 const SizedBox(height: 16),
// //                 const Text(
// //                   'Failed to join call:',
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(_errorMessage!, textAlign: TextAlign.center),
// //                 const SizedBox(height: 16),
// //                 ElevatedButton(
// //                   onPressed: () {
// //                     setState(() {
// //                       _errorMessage = null;
// //                       _isJoining = true;
// //                     });
// //                     _initializeCall();
// //                   },
// //                   child: const Text('Retry'),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       );
// //     }

// //     return Scaffold(
// //       body: Container(
// //         color: Colors.black,
// //         child: StreamCallContainer(
// //           call: _call!,
// //           onBackPressed: () {
// //             debugPrint('Back button pressed');
// //           },
// //           onCancelCallTap: () {
// //             debugPrint('Cancel call pressed');
// //           },
// //           onLeaveCallTap: _endCall,
// //           onDeclineCallTap: () {
// //             debugPrint('Decline call pressed');
// //           },
// //         ),
// //       ),
// //     );
// //   }
// // }



// import 'package:flutter/material.dart';
// import 'package:stream_video_flutter/stream_video_flutter.dart';
// import 'package:permission_handler/permission_handler.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }

// // Singleton manager for StreamVideo client
// class StreamVideoManager {
//   static final StreamVideoManager _instance = StreamVideoManager._internal();

//   factory StreamVideoManager() => _instance;

//   StreamVideoManager._internal();

//   StreamVideo? client;

//   Future<void> initialize(String apiKey, String userId, String userToken) async {
//     if (client == null) {
//       client = StreamVideo(
//         apiKey,
//         user: User.regular(userId: userId, name: userId),
//         userToken: userToken,
//       );
//     }
//   }

//   Future<void> dispose() async {
//     if (client != null) {
//       await client!.dispose();
//       client = null;
//     }
//   }
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Video Call App',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   static const _apiKey = 'kfrkdcpzcajj';
//   static const _roomId = 'test-room';

//   String _getRandomUserId() {
//     return 'test-user';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Video Call App'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(32.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.video_call,
//                 size: 100,
//                 color: Colors.blue[600],
//               ),
//               const SizedBox(height: 24),
//               const Text(
//                 'Welcome to Video Call App',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Connect with others in the test room',
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 32),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   Navigator.of(context).push(MaterialPageRoute(
//                       builder: (context) => CallScreen(
//                             apiKey: _apiKey,
//                             roomId: _roomId,
//                             userId: _getRandomUserId(),
//                           )));
//                 },
//                 icon: const Icon(Icons.videocam),
//                 label: const Text('Join Video Call'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue,
//                   foregroundColor: Colors.white,
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
//                   textStyle: const TextStyle(fontSize: 18),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Room: $_roomId',
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class CallScreen extends StatefulWidget {
//   final String apiKey;
//   final String roomId;
//   final String userId;

//   const CallScreen({
//     super.key,
//     required this.apiKey,
//     required this.roomId,
//     required this.userId,
//   });

//   @override
//   State<CallScreen> createState() => _CallScreenState();
// }

// class _CallScreenState extends State<CallScreen> {
//   final StreamVideoManager manager = StreamVideoManager();
//   Call? _call;
//   bool _isJoining = true;
//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _initializeCall();
//   }

//   Future<void> _initializeCall() async {
//     try {
//       // Request permissions
//       final permissions = await [
//         Permission.camera,
//         Permission.microphone,
//       ].request();

//       if (permissions[Permission.camera] != PermissionStatus.granted ||
//           permissions[Permission.microphone] != PermissionStatus.granted) {
//         throw Exception('Camera and microphone permissions are required.');
//       }

//       // Initialize client singleton once
//       await manager.initialize(
//         widget.apiKey,
//         widget.userId,
//         'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdC11c2VyIn0.eITeSJ3TQWJYw1Eu8GOTSOFBEYbBuGAnwaW0jK8jOlA',
//       );

//       // If there is an existing call, leave it before making a new one
//       if (_call != null) {
//         await _call!.leave();
//         _call = null;
//       }

//       // Create the call object
//       _call = manager.client!.makeCall(
//         callType: StreamCallType.defaultType(),
//         id: widget.roomId,
//       );

//       await _call!.getOrCreate();

//       setState(() {
//         _isJoining = false;
//         _errorMessage = null;
//       });

//       await _call!.join();
//     } catch (e, st) {
//       debugPrint('Error initializing call: $e');
//       debugPrint('Stack trace: $st');
//       setState(() {
//         _isJoining = false;
//         _errorMessage = e.toString();
//       });
//     }
//   }

//   Future<void> _endCall() async {
//     if (_call != null) {
//       try {
//         await _call!.leave();
//       } catch (e) {
//         debugPrint('Error leaving call: $e');
//       }
//       _call = null;
//     }
//     if (mounted) {
//       Navigator.of(context).pop();
//     }
//   }

//   @override
//   void dispose() {
//     // Just leave call here, do not dispose client since it's singleton for app lifecycle
//     _call?.leave();
//     _call = null;
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isJoining || (_call == null && _errorMessage == null)) {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('Video Call'),
//           backgroundColor: Colors.blue,
//           foregroundColor: Colors.white,
//         ),
//         body: const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircularProgressIndicator(),
//               SizedBox(height: 16),
//               Text('Joining call...'),
//             ],
//           ),
//         ),
//       );
//     }

//     if (_errorMessage != null) {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('Video Call Error'),
//           backgroundColor: Colors.red,
//           foregroundColor: Colors.white,
//         ),
//         body: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(Icons.error, size: 64, color: Colors.red),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'Failed to join call:',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(_errorMessage!, textAlign: TextAlign.center),
//                 const SizedBox(height: 16),
//                 ElevatedButton(
//                   onPressed: () {
//                     setState(() {
//                       _errorMessage = null;
//                       _isJoining = true;
//                     });
//                     _initializeCall();
//                   },
//                   child: const Text('Retry'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       body: Container(
//         color: Colors.black,
//         child: StreamCallContainer(
//           call: _call!,
//           onBackPressed: () {
//             debugPrint('Back button pressed');
//           },
//           onCancelCallTap: () {
//             debugPrint('Cancel call pressed');
//           },
//           onLeaveCallTap: _endCall,
//           onDeclineCallTap: () {
//             debugPrint('Decline call pressed');
//           },
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Video Call App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

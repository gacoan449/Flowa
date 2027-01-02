import 'dart:io';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class VoiceRecorderWidget extends StatefulWidget {
  final String messageId; // ID pesan untuk metadata
  final Function(String) onUploadComplete;

  const VoiceRecorderWidget({Key? key, required this.messageId, required this.onUploadComplete}) : super(key: key);

  @override
  _VoiceRecorderWidgetState createState() => _VoiceRecorderWidgetState();
}

class _VoiceRecorderWidgetState extends State<VoiceRecorderWidget> {
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _isRecording = false;

  Future<void> _startRecording() async {
    if (await _audioRecorder.hasPermission()) {
      await _audioRecorder.start(const RecordConfig(), path: 'audio.m4a');
      setState(() => _isRecording = true);
    }
  }

  Future<void> _stopRecording() async {
    final path = await _audioRecorder.stop();
    setState(() => _isRecording = false);

    if (path != null) {
      final file = File(path);
      final ref = FirebaseStorage.instance.ref().child('voice_notes/${const Uuid().v4()}.m4a');
      
      // Upload dengan metadata messageId agar Cloud Function bisa memprosesnya
      await ref.putFile(file, SettableMetadata(customMetadata: {'messageId': widget.messageId}));
      widget.onUploadComplete(await ref.getDownloadURL());
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isRecording ? Icons.stop : Icons.mic, color: _isRecording ? Colors.red : Colors.blue),
      onPressed: _isRecording ? _stopRecording : _startRecording,
    );
  }
}

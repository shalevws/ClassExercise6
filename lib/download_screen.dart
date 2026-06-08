import 'package:flutter/material.dart';

enum DownloadStatus { get, downloading, open }

class DownloadScreen extends StatefulWidget {
  const DownloadScreen({Key? key}) : super(key: key);

  @override
  State<DownloadScreen> createState() => _DownloadScreenState();
}

class _DownloadScreenState extends State<DownloadScreen> {
  final List<DownloadStatus> _statuses = [
    DownloadStatus.open,        
    DownloadStatus.downloading, 
    DownloadStatus.get,        
    DownloadStatus.get,
    DownloadStatus.get,
    DownloadStatus.get,
  ];

  // פונקציה שמדמה הורדה בלחיצה
  void _toggleDownload(int index) {
    setState(() {
      if (_statuses[index] == DownloadStatus.get) {
        _statuses[index] = DownloadStatus.downloading;
        
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              _statuses[index] = DownloadStatus.open;
            });
          }
        });
      } else if (_statuses[index] == DownloadStatus.open) {
        _statuses[index] = DownloadStatus.get;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Apps', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: _statuses.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.redAccent, Colors.blueAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.ac_unit, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'App ${index + 1}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Lorem ipsum dolor sit...',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  
                  _buildDownloadButton(index),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDownloadButton(int index) {
    final status = _statuses[index];

    switch (status) {
      case DownloadStatus.get:
        return SizedBox(
          width: 75,
          height: 32,
          child: ElevatedButton(
            onPressed: () => _toggleDownload(index),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[200],
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('GET', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 13)),
          ),
        );

      case DownloadStatus.downloading:
        return SizedBox(
          width: 75,
          height: 32,
          child: Stack(
            alignment: Alignment.center,
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.stop, size: 14, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    _statuses[index] = DownloadStatus.get; 
                  });
                },
              ),
            ],
          ),
        );

      case DownloadStatus.open:
        return SizedBox(
          width: 75,
          height: 32,
          child: ElevatedButton(
            onPressed: () => _toggleDownload(index),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[200],
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('OPEN', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 13)),
          ),
        );
    }
  }
}
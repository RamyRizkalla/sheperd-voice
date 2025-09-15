import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class AssetPDFViewer extends StatefulWidget {
  final String assetPath;
  final String title;

  const AssetPDFViewer({
    super.key,
    required this.assetPath,
    required this.title,
  });

  @override
  _AssetPDFViewerState createState() => _AssetPDFViewerState();
}

class _AssetPDFViewerState extends State<AssetPDFViewer> {
  late PDFViewController _pdfViewController;
  String? localPath;

  @override
  void initState() {
    super.initState();
    preparePdf().then((path) {
      setState(() {
        localPath = path;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    print('Asset Path-------------${widget.assetPath}');
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // Note: Sharing from assets might require saving the file to a
              // temporary directory first, as the 'share_plus' package
              // needs a file path on the device's file system.
              // For a simple display, this is not needed.
            },
          ),
        ],
      ),
      body: localPath == null
          ? const Center(child: CircularProgressIndicator())
          : PDFView(
              filePath: localPath,
              autoSpacing: true,
              enableSwipe: true,
              nightMode: false,
              onViewCreated: (PDFViewController vc) {
                setState(() {
                  _pdfViewController = vc;
                });
              },
              onRender: (_pages) {
                print("PDF rendered with $_pages pages");
              },
              onError: (error) {
                print("PDF error: $error");
              },
              onPageError: (page, error) {
                print("Page error on page $page: $error");
              },
            ),
    );
  }

  Future<String> preparePdf() async {
    final ByteData bytes = await rootBundle.load(widget.assetPath);
    final String dir = (await getTemporaryDirectory()).path;
    final String filePath = '$dir/${widget.title}.pdf';

    final File file = File(filePath);
    await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);

    print('File Path-------$filePath');
    return filePath;
  }
}

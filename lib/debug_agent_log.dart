import 'dart:convert';
import 'dart:io';

void agentLog({
  required String hypothesisId,
  required String location,
  required String message,
  Map<String, Object?> data = const {},
  String runId = 'pre-fix',
}) {
  // #region agent log
  final payload = <String, Object?>{
    'sessionId': '223e62',
    'runId': runId,
    'hypothesisId': hypothesisId,
    'location': location,
    'message': message,
    'data': data,
    'timestamp': DateTime.now().millisecondsSinceEpoch,
  };
  final body = jsonEncode(payload);
  try {
    File(r'd:\projects\notes_app\debug-223e62.log').writeAsStringSync(
      '$body\n',
      mode: FileMode.append,
    );
  } catch (_) {}
  for (final host in ['127.0.0.1', '10.0.2.2']) {
    () async {
      try {
        final client = HttpClient();
        final req = await client.postUrl(
          Uri.parse(
            'http://$host:7435/ingest/a7d19be2-b46a-4e71-a602-5fe058558cd8',
          ),
        );
        req.headers.set('Content-Type', 'application/json');
        req.headers.set('X-Debug-Session-Id', '223e62');
        req.add(utf8.encode(body));
        await req.close();
        client.close(force: true);
      } catch (_) {}
    }();
  }
  // #endregion
}

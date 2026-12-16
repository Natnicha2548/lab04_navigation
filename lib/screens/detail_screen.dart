import 'package:flutter/material.dart';

// TODO(Step 6): Add `import '../models/task.dart';`
import '../models/task.dart';

/// S3: receives a Task through the constructor; "Mark done" pops true.
/// (This is what the `stful` snippet generates for the name DetailScreen.)
class DetailScreen extends StatefulWidget {
  // TODO(Step 6): Add `required this.task` to the constructor:
  //   const DetailScreen({super.key, required this.task});

  // รับออบเจกต์ Task ทาง constructor เพื่อนำมาแสดงและอัปเดตสถานะ
  const DetailScreen({super.key, required this.task});

  // TODO(Step 6): Add the field `final Task task;`
  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // TODO(Step 8): Add the field
  //   final _app = AppLifecycleListener(
  //       onPause: () => debugPrint('App: paused'));

  // TODO(Step 8): Override initState: call super.initState(), then
  //   debugPrint('Detail: initState');

  // TODO(Step 8): Override dispose: _app.dispose();
  //   debugPrint('Detail: dispose'); then super.dispose();

  // TODO(Step 6): Add `void _done() => Navigator.pop(context, true);`

  // Listener สำหรับฟังเหตุการณ์ lifecycle ของแอปพลิเคชัน เช่น ตอนถูกพักไปเบื้องหลัง
  late final AppLifecycleListener _app;

  @override
  void initState() {
    super.initState();
    // ดักจับจังหวะที่แอปเข้าสู่สถานะ paused แล้วพิมพ์ log ลง Debug Console
    _app = AppLifecycleListener(
      onPause: () => debugPrint('App: paused'),
    );
    // พิมพ์ log ตอน State ของหน้า Detail ถูกสร้างครั้งแรก
    debugPrint('Detail: initState');
  }

  // กดปุ่ม Mark done เพื่อปิดหน้า Detail และส่งค่า true กลับไปให้ HomeScreen
  void _done() => Navigator.pop(context, true);

  @override
  void dispose() {
    // คืนทรัพยากรของ AppLifecycleListener เพื่อป้องกัน memory leak
    _app.dispose();
    // พิมพ์ log ตอนหน้า Detail ถูกทำลายออกจาก widget tree (เช่น ตอนกด back หรือ pop)
    debugPrint('Detail: dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO(Step 6): final t = widget.task; then return a Scaffold with
    //   appBar: AppBar(title: Text('${t.title} · [ID]')),
    //   body: Center(child: FilledButton(onPressed: _done,
    //       child: const Text('Mark done'))),
    // อ่าน Task ที่ถูกส่งเข้ามาผ่าน widget
    final t = widget.task;
    return Scaffold(
      // AppBar แสดงชื่อ task และรหัสนักศึกษาตามกติกาทุกหน้าจอ
      appBar: AppBar(title: Text('${t.title} · 67103556')),
      body: Center(
        // ปุ่มสำหรับยืนยันว่า task นี้ทำเสร็จแล้ว
        child: FilledButton(
          onPressed: _done,
          child: const Text('Mark done'),
        ),
      ),
    );
  }
}

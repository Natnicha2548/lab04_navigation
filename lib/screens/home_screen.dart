import 'package:flutter/material.dart';

// TODO(Step 3): Add `import '../models/task.dart';`
// TODO(Step 5): Add `import 'add_screen.dart';`
// TODO(Step 7): Add `import 'detail_screen.dart';`
import '../models/task.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// S1: the start screen and the hub of the navigation map.
/// (This is what the `stful` snippet generates for the name HomeScreen.)
// หน้าหลักที่เป็นศูนย์กลางของแอป เก็บรายการ task และเปิดหน้าย่อยเพื่อรับผลลัพธ์กลับ
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO(Step 3): Add the list field (it lives in State because it changes):
  //   final _tasks = [Task('Read T4 notes')];

  // เก็บรายการ task ไว้ใน State เพราะลิสต์จะเปลี่ยนเมื่อเพิ่ม task หรือเปลี่ยนสถานะเป็น Done
  final List<Task> _tasks = [
    Task('Read T4 notes'),
  ];

  // TODO(Step 5): Add `Future<void> _openAdd() async { ... }` that
  //   awaits Navigator.push(context, MaterialPageRoute<Task>(
  //   builder: (_) => const AddScreen())), returns if `!mounted` or the
  //   task is null (back button), otherwise setState(() => _tasks.add(task)).

  // เปิดหน้า AddScreen แล้ว await รอผลลัพธ์ (ได้ Task ใหม่เมื่อกด Enter หรือได้ null เมื่อกด back)
  Future<void> _openAdd() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    // ถ้าหน้าจอถูก dispose ไปแล้ว หรือผู้ใช้กด back (task == null) ให้หยุดและไม่แก้ลิสต์
    if (!mounted || task == null) return;
    // เพิ่ม task ใหม่เข้าสู่ _tasks และสั่งรีเฟรชหน้าจอ
    setState(() => _tasks.add(task));
  }

  // TODO(Step 7): Add `Future<void> _openDetail(Task t) async { ... }` that
  //   awaits Navigator.push(context, MaterialPageRoute<bool>(
  //   builder: (_) => DetailScreen(task: t))), returns if `!mounted` or
  //   `done != true`, otherwise setState(() => t.done = true).

  // เปิดหน้า DetailScreen โดยส่ง Task ที่เลือกเข้าไป แล้วรอรับค่า bool (true เมื่อกดปุ่ม Mark done)
  Future<void> _openDetail(Task t) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(task: t)),
    );
    // อัปเดตสถานะเฉพาะเมื่อ widget ยัง mounted และผลลัพธ์ที่ส่งกลับมาเป็น true
    if (!mounted || done != true) return;
    setState(() => t.done = true);
  }

  @override
  Widget build(BuildContext context) {
    // TODO(Step 3): Return a Scaffold with
    //   appBar: AppBar(title: const Text('Lab L4 · [ID]')),  // your student ID
    //   body: ListView(children: [
    //     for (final t in _tasks) ListTile(title: Text(t.title)),
    //   ]),
    // TODO(Step 5): Add to the Scaffold a floatingActionButton:
    //   FloatingActionButton(onPressed: _openAdd,
    //       child: const Icon(Icons.add)),
    // TODO(Step 7): Replace the ListTile with one that also has
    //   subtitle: Text(t.status) and onTap: () => _openDetail(t).
    return Scaffold(
      // AppBar แสดงชื่อแล็บและรหัสนักศึกษา
      appBar: AppBar(
        title: const Text('Lab L4 · 67103556'),
      ),
      // แสดงรายการ task ทั้งหมดใน ListView
      body: ListView(
        children: [
          for (final t in _tasks)
            ListTile(
              title: Text(t.title),
              // แสดงสถานะ 'Open' หรือ 'Done' จาก getter status ของ Task
              subtitle: Text(t.status),
              // แตะแถวเพื่อเปิดหน้า DetailScreen ของ task นั้น
              onTap: () => _openDetail(t),
            ),
        ],
      ),
      // ปุ่มลอย '+' สำหรับเปิดหน้า AddScreen
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}

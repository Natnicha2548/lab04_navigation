import 'package:flutter/material.dart';

// TODO(Step 4): Add `import '../models/task.dart';`
import '../models/task.dart';

/// S2: type a title, press Enter, pop a new Task back to Home.
/// It never touches Home's list: it only returns a result.

// หน้าเพิ่ม Task ใหม่: รับข้อความจาก TextField แล้ว pop ส่ง Task กลับไปให้ HomeScreen
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(Step 4): Return a Scaffold with
    //   appBar: AppBar(title: const Text('Add · [ID]'))  (its back arrow
    //   pops with no value: null; put your student ID in place of [ID])
    //   body: TextField(onSubmitted: (text) { ... })
    // In onSubmitted: final t = text.trim(); if t.isEmpty, return (stay on
    // this screen); otherwise Navigator.pop(context, Task(t)).
    return Scaffold(
      // AppBar แสดงชื่อหน้าและรหัสนักศึกษา (ปุ่ม back มุมซ้ายจะ pop กลับโดยคืนค่า null)
      appBar: AppBar(title: const Text('Add · 67103556')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        // ช่องพิมพ์ชื่อ task ทำงานเมื่อผู้ใช้กด Enter (onSubmitted)
        child: TextField(
          onSubmitted: (text) {
            // ตัดช่องว่างหัว-ท้ายออก
            final t = text.trim();
            // ถ้าข้อความว่างหรือมีแต่ช่องว่าง ให้หยุดและอยู่หน้า Add ต่อ ไม่ส่งค่ากลับ
            if (t.isEmpty) return;
            // ปิดหน้า Add และส่งออบเจกต์ Task ใหม่กลับไปให้ HomeScreen
            Navigator.pop(context, Task(t));
          },
        ),
      ),
    );
  }
}

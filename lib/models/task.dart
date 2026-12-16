// lib/models/task.dart
// Plain Dart model: no Flutter import, no UI.
class Task {
  // TODO(Step 2): Add the constructor `Task(this.title, {this.done = false});`
  // TODO(Step 2): Add the field `final String title;`
  // TODO(Step 2): Add the field `bool done;` (NOT final: Home changes it
  //   when Detail pops true).
  // TODO(Step 2): Add the getter
  //   `String get status => done ? 'Done' : 'Open';`
  
  // Constructor รับชื่อ task (title) และสถานะเสร็จสิ้น (done) ซึ่งค่าเริ่มต้นเป็น false
  Task(this.title, {this.done = false});

  // ชื่อของ task กำหนดเป็น final เพราะไม่เปลี่ยนหลังสร้าง
  final String title;

  // สถานะว่าเสร็จหรือยัง สามารถเปลี่ยนเป็น true ได้เมื่อทำเสร็จ
  bool done;

  // Getter แปลงค่า boolean ของ done เป็นข้อความสถานะให้ UI นำไปแสดงผล
  String get status => done ? 'Done' : 'Open';
}

// ไฟล์ประเภท model เป็นไฟล์ที่จะแมปกับตารางในฐานข้อมูลที่จะทำงานด้วย
class Run {
  // ตัวแปรที่แมปกับคอลัมน์ในตาราง
  String? id;
  String? createdAt; // คอลัมน์ created_at
  String? runWhere;
  String? runPerson;
  int? runDistance;
  String? runImageUrl;

  // constructor เพื่อสร้าง object และแพ็คข้อมูล
  Run({
    this.id,
    this.createdAt,
    this.runWhere,
    this.runPerson,
    this.runDistance,
    this.runImageUrl,
  });

  // คำสั่งแปลงข้อมูลจาก supabase ซึ่งเป็น JSON ให้เป็น object หรือข้อมูลที่เราต้องมาใช้ฝั่งแอปฯ เรียกว่า fromJson
  factory Run.fromJson(Map<String, dynamic> json) => Run(
        id: json["id"],
        createdAt: json["created_at"], // เพราะคอลัมน์ใน supabase คือ created_at
        runWhere: json["runWhere"],
        runPerson: json["runPerson"],
        runDistance:
            json["runDistance"] as int?, // เพราะคอลัมน์ใน supabase คือ integer
        runImageUrl: json["runImageUrl"],
      );

  // คำสั่งแปลงข้อมูลจาก object หรือข้อมูลฝั่งแอปฯ ไปเป็น JSON เรียกว่า toJson เพื่อส่งไป supabase
  Map<String, dynamic> toJson() => {
        // ยกเว้น id กับ createdAt เพราะเป็นคอลัมน์ที่ Supabase จะสร้างให้เองอัตโนมัติ
        "runWhere": runWhere,
        "runPerson": runPerson,
        "runDistance": runDistance,
        "runImageUrl": runImageUrl,
      };
}

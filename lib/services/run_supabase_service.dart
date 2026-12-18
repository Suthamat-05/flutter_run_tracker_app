// ไฟล์ประเภท service เป็นไฟล์ที่มีคำสั่งที่ทำงานกับตารางในฐานข้อมูล
// คือ การเพิ่ม ลบ แก้ไขข้อมูล ค้นหา/ตรวจสอบ/ดึง/ดูข้อมูล
// รวมถึงการอัปโหลดไฟล์ไปที่ Storage ของ Supabase ด้วย

import 'package:flutter_run_tracker_app/models/run.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RunSupabaseService {
  // สร้าง object/ตัวแทนของ SupabaseClient เพื่อเรียกใช้คำสั่งต่าง ๆ ของ Supabase
  final SupabaseClient supabase = Supabase.instance.client;

  // ส่วนของคำสั่งการทำงานต่างๆ กับตารางในฐานข้อมูลบน Supabase
  // คำสั่งดึงข้อมูลทั้งหมดจากตาราง run_tb ------------------------------------------
  Future<List<Run>> getAllRun() async {
    // ตัวแปรเก็บข้อมูลที่ดึงมากจากตาราง run_tb ซึ่งจะเป็น JSON
    final responseData = await supabase.from('run_tb').select('*');

    // แปลงข้อมูล JSON เป็นข้อมูลที่ใช้ในแอปฯ ผ่านการใช้งาน model ของ Run ที่สร้างไว้
    return responseData.map((e) => Run.fromJson(e)).toList();
  }

  // คำสั่ง Upload ไฟล์ไปยัง Bucket: run_bk ที่ Storage ของ Supabase ---------------
  Future<String> uploadFile(XFile fileUpload) async {
    //ตั้งชื่อไฟล์ใหม่เพื่อไม่ให้ซ็ำกันเวลาอัปโหลด
    final newFileName =
        '${DateTime.now().millisecondsSinceEpoch}_${fileUpload.name}';

    //อัปโหลดไฟล์ไปยัง Bucket: run_bk ด้วยชื่อไฟล์ใหม่
    await supabase.storage.from('run_bk').uploadBinary(
          newFileName,
          await fileUpload.readAsBytes(),
          fileOptions: FileOptions(contentType: fileUpload.mimeType),
        );

    //เอาที่อยู่ของไฟล์ส่งกลับไปที่จุด upload เพื่อเอาไปบันทึกลงตาราง
    return supabase.storage.from('run_bk').getPublicUrl(newFileName);
  }

  // คำสั่งเพิ่มข้อมูลลงในตาราง run_tb ----------------------------------------------
  Future<void> addRun(Run runData) async {
    await supabase.from('run_tb').insert(runData.toJson());
  }

  // คำสั่งแก้ไขข้อมูลในตาราง run_tb -----------------------------------------------
  Future<void> updateRun(Run runData, String id) async {
    await supabase.from('run_tb').update(runData.toJson()).eq('id', id);
  }

  // คำสั่งลบข้อมูลในตาราง run_tb ---------------------------------------------------
  Future<void> deleteRun(String id) async {
    await supabase.from('run_tb').delete().eq('id', id);
  }

  // คำสั่ง Remove ไฟล์ออกจาก Bucket: run_bk ที่ Storage ของ Supabase ---------------
  Future<void> removeFile(String fileRemove) async {
    await supabase.storage.from('run_bk').remove([fileRemove]);
  }
}

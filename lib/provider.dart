import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'dbhelper.dart';

class ProviderClass with ChangeNotifier{

  ProviderClass() {
    getStudents();
  }

  TextEditingController nameController= TextEditingController();
  TextEditingController emailController= TextEditingController();
  int? studentId;

  XFile?selectImages;

  List<Map<String, dynamic>> students = [];

  void insertData()async{
    var student = {
      "name" : nameController.text.toString(),
      "email": emailController.text.toString(),
      "image": selectImages?.path,
    };
    studentId =await DbHelper.insertStudents(student);
    clearFields();
    getStudents();
  }

  Future<void> getStudents()async{
    var studentList =await DbHelper.selectStudents();
    if(studentList != null) {
      students.clear();
      students.addAll(studentList);
      notifyListeners();
    }
  }

  void deleteStudent(int id)async{
    await DbHelper.deleteStudent(id);
    getStudents();
  }

  void updateStudent(int id)async{
    var data = {
      "name" : nameController.text.toString(),
      "email" : emailController.text.toString(),
      "image": selectImages?.path,
    };
    clearFields();
    DbHelper.updateData(data, id);
    getStudents();
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    selectImages = null;
    notifyListeners();
  }

  Future<void> picImages() async {
    selectImages = await ImagePicker().pickImage(source: ImageSource.gallery);
    notifyListeners();
  }

}
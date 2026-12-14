import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:project_recorder/util/constant_util.dart';

class RecordPageController extends GetxController {
  RxString pageTitle = "中英文".obs;

  RxString languageName = "".obs;
  String name = (Get.arguments != null
      ? Get.arguments[ConstantUtil.languageName]
      : "中英文");

  RxBool recording = false.obs;
  RxBool isPlaying = false.obs;

  bool _isRecording = false;
  String? _filePath;

  @override
  onInit() {
    super.onInit();
    languageName.value = name;
  }

  Future<void> startRecording() async {
    final directory = await getApplicationDocumentsDirectory();
    _filePath = '${directory.path}/recording.aac';

    _isRecording = true;
  }

  Future<String?> stopRecording() async {
    _isRecording = false;
    return _filePath;
  }

  Future<bool> isRecording() async {
    return _isRecording;
  }
}

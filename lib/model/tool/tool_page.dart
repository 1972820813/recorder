import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'tool_page_controller.dart';

class ToolPage extends GetView<ToolPageController> {
  static const routeName = "/tool_page";

  const ToolPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      padding: EdgeInsets.all(10.w),
      children: [],
    );
  }
}

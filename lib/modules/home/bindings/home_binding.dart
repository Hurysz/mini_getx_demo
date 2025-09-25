import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../../data/services/local_service.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    final localService = LocalService();
    localService.init(); // 🔹 Inicializa Hive aquí

    Get.put(HomeController(
      apiService: ApiService(),
      localService: localService,
    ));
  }
}

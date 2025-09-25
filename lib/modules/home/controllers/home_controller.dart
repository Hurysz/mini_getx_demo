import 'package:get/get.dart';
import '../../../data/models/post_model.dart';
import '../../../data/services/api_service.dart';
import '../../../data/services/local_service.dart';

class HomeController extends GetxController {
  final ApiService apiService;
  final LocalService localService;

  var posts = <Post>[].obs;
  var isLoading = false.obs;

  HomeController({required this.apiService, required this.localService});

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      final result = await apiService.fetchPosts();
      posts.assignAll(result);
      await localService.savePosts(result);
    } catch (e) {
      // Si falla el API, cargamos de Hive
      posts.assignAll(localService.getPosts());
    } finally {
      isLoading.value = false;
    }
  }
}

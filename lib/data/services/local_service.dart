import 'package:hive_flutter/hive_flutter.dart';
import '../models/post_model.dart';

class LocalService {
  late Box _box;

  Future<void> init() async {
    _box = await Hive.openBox('postsBox');
  }

  Future<void> savePosts(List<Post> posts) async {
    await _box.put('posts', posts.map((p) => p.toJson()).toList());
  }

  List<Post> getPosts() {
    final data = _box.get('posts', defaultValue: []);
    return (data as List).map((e) => Post.fromJson(e)).toList();
  }
}

import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/category.dart';

class CategoryService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Fetch all categories from Supabase
  Future<List<Category>> getCategories() async {
    try {
      final response = await _supabase
          .from('categories')
          .select('*')
          .order('name');

      final List<Category> categories = (response as List)
          .map((json) => Category.fromJson(json))
          .toList();

      return categories;
    } catch (e) {
      print('Error fetching categories: $e');
      rethrow;
    }
  }

  /// Fetch a single category by ID
  Future<Category?> getCategoryById(int id) async {
    try {
      final response = await _supabase
          .from('categories')
          .select('*')
          .eq('id', id)
          .single();

      return Category.fromJson(response);
    } catch (e) {
      print('Error fetching category by ID: $e');
      return null;
    }
  }

  /// Search categories by name
  Future<List<Category>> searchCategories(String query) async {
    try {
      final response = await _supabase
          .from('categories')
          .select('*')
          .ilike('name', '%$query%')
          .order('name');

      final List<Category> categories = (response as List)
          .map((json) => Category.fromJson(json))
          .toList();

      return categories;
    } catch (e) {
      print('Error searching categories: $e');
      return [];
    }
  }
}

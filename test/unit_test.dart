import 'package:flutter_test/flutter_test.dart';
import 'package:peticiones_post/models/user_model.dart';

void main() {
  group('User.fromJson', () {
    test('should parse id as int correctly', () {
      final json = {'id': 1, 'name': 'Test User', 'job': 'Developer'};
      final user = User.fromJson(json);
      expect(user.id, 1);
      expect(user.name, 'Test User');
    });

    test('should parse id as String correctly', () {
      final json = {'id': '2', 'name': 'Another User', 'job': 'Manager'};
      final user = User.fromJson(json);
      expect(user.id, 2);
      expect(user.name, 'Another User');
    });

    test('should handle missing name and job gracefully', () {
      final json = {'id': 3};
      final user = User.fromJson(json);
      expect(user.id, 3);
      expect(user.name, '');
      expect(user.job, '');
    });
  });
}

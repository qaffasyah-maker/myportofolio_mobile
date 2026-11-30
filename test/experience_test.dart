import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/experience.dart';

void main() {
  test('Experience parses snake_case JSON', () {
    final e = Experience.fromJson({
      'id': '1',
      'company': 'PT A',
      'position': 'Intern',
      'start_date': '2025-01-01',
      'end_date': null,
    });
    expect(e.company, 'PT A');
    expect(e.startDate, '2025-01-01');
    expect(e.endDate, isNull);
    expect(e.description, '');
  });

  test('toJson omits id and uses snake_case', () {
    const e = Experience(
      company: 'PT A',
      position: 'Intern',
      startDate: '2025-01-01',
      id: '1',
    );
    final json = e.toJson();
    expect(json.containsKey('id'), isFalse);
    expect(json['start_date'], '2025-01-01');
  });
}

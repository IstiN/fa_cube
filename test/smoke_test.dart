import 'package:fa_cube/fa_cube.dart';
import 'package:test/test.dart';

void main() {
  test('scaffold smoke', () {
    // The real suite lands with the extraction from flutter_agent_harness.
    expect(scaffoldMarker(), 'fa_cube scaffold');
  });
}

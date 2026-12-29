import 'package:sdp_transform/sdp_transform.dart';
import 'package:test/test.dart';

void main() {
  test('lines that are not type=value are ignored', () {
    final session = parse('v=0\r\n \r\nx\r\ns=x\r\n');

    expect(session['version'], 0);
    expect(session['name'], 'x');
  });
}

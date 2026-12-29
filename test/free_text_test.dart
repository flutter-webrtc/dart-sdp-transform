import 'package:sdp_transform/sdp_transform.dart';
import 'package:test/test.dart';

void main() {
  test('free text lines are kept whole and are not invalid', () {
    final session = parse('v=0\r\ns=My Test Session\r\ni=Some info\r\nt=0 0\r\n');

    expect(session['name'], 'My Test Session');
    expect(session['description'], 'Some info');
    expect(session['invalid'], isNull);
    expect(write(session, null), contains('s=My Test Session\r\n'));
  });
}

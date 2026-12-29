import 'package:sdp_transform/sdp_transform.dart';
import 'package:test/test.dart';

void main() {
  test('write honours outerOrder', () {
    final session = parse('v=0\r\ns=x\r\nt=0 0\r\n');

    expect(
      write(session, {
        'outerOrder': ['v', 't', 's'],
      }),
      'v=0\r\nt=0 0\r\ns=x\r\n',
    );
  });
}

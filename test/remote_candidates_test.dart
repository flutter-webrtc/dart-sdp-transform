import 'package:sdp_transform/sdp_transform.dart';
import 'package:test/test.dart';

void main() {
  test('remote candidates are parsed', () {
    expect(
      parseRemoteCandidates('1 203.0.113.1 54400 2 203.0.113.1 54401'),
      [
        {'component': 1, 'ip': '203.0.113.1', 'port': 54400},
        {'component': 2, 'ip': '203.0.113.1', 'port': 54401},
      ],
    );
  });
}

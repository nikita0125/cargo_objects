// import 'package:cargo_objets/data/services/api_service.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:dio/dio.dart';
// import 'package:mockito/mockito.dart';
// class MockDio extends Mock implements Dio {}

// void main() {
//   test('ApiService getObjects returns list', () async {
//     final dio = MockDio();
//     final service = ApiService();
//     // inject mock
//     // ignore: invalid_use_of_internal_member
//     service._dio.options.baseUrl = ''; // not ideal; simple smoke test
//     service._dio.options.baseUrl = ''; // not ideal; simple smoke test

//     when(() => dio.get(any())).thenAnswer((_) async => Response(
//       requestOptions: RequestOptions(),
//       data: [
//         {"id": "1", "name": "Phone", "data": {"color": "black"}}
//       ],
//       statusCode: 200,
//     ));

//     // This file is illustrative; in real    final list = await service.getObjects();
//     expect(list.first.name, 'Phone');
//   });
// }

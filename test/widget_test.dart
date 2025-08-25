// import 'package:cargo_objets/controllers/api_controller.dart';
// import 'package:cargo_objets/models/data_model.dart';
// import 'package:cargo_objets/services/api_service.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:get/get_connect/http/src/http/mock/http_request_mock.dart';
// import 'package:http/http.dart' as http;
// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';


// @GenerateMocks([http.Client, ApiService])
// void main() {
//   group('ApiService Tests', () {
//     late ApiService apiService;
//     late MockClient mockClient;

//     setUp(() {
//       mockClient = MockClient();
//       apiService = ApiService(client: mockClient); // inject mock client
//     });

//     test('fetchObjects returns list of DataModel on successful response', () async {
//       // Arrange
//       const responseBody = '''[
//         {"id": "1", "name": "Test Object", "data": {"key": "value"}},
//         {"id": "2", "name": "Another Object", "data": {"color": "red"}}
//       ]''';

//       when(mockClient.get(Uri.parse('https://api.restful-api.dev/objects')))
//           .thenAnswer((_) async => http.Response(responseBody, 200));

//       // Act
//       final result = await apiService.fetchObjects();

//       // Assert
//       expect(result, isA<List<DataModel>>());
//       expect(result.length, 2);
//       expect(result[0].name, 'Test Object');
//       expect(result[1].name, 'Another Object');
//     });

//     test('createObject throws exception on failure', () async {
//       final testObject = DataModel(name: 'Test', data: {'key': 'value'});

//       when(mockClient.post(any, body: anyNamed('body')))
//           .thenAnswer((_) async => http.Response('error', 400));

//       expect(() => apiService.createObject(testObject),
//           throwsA(isA<Exception>()));
//     });
//   });

//   group('ApiController Tests', () {
//     late ApiController apiController;
//     late MockApiService mockApiService;

//     setUp(() {
//       Get.reset();
//       mockApiService = MockApiService();
//       Get.put<ApiService>(mockApiService);
//       apiController = ApiController();
//     });

//     test('fetchObjects updates objects list on success', () async {
//       final mockObjects = [
//         DataModel(id: '1', name: 'Test Object', data: {'key': 'value'}),
//         DataModel(id: '2', name: 'Another Object', data: {'color': 'red'}),
//       ];

//       when(mockApiService.fetchObjects()).thenAnswer((_) async => mockObjects);

//       await apiController.fetchObjects();

//       expect(apiController.objects.length, 2);
//       expect(apiController.objects[0].name, 'Test Object');
//       expect(apiController.isLoading.value, false);
//     });

//     test('deleteObject removes object from list optimistically', () async {
//       final mockObjects = [
//         DataModel(id: '1', name: 'Test Object', data: {'key': 'value'}),
//         DataModel(id: '2', name: 'Another Object', data: {'color': 'red'}),
//       ];

//       apiController.objects.assignAll(mockObjects);

//       when(mockApiService.deleteObject('1')).thenAnswer((_) async => true);

//       await apiController.deleteObject('1');

//       expect(apiController.objects.length, 1);
//       expect(apiController.objects[0].id, '2');
//     });

//     tearDown(() {
//       Get.reset();
//     });
//   });
// }

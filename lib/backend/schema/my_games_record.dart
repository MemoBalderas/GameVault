import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MyGamesRecord extends FirestoreRecord {
  MyGamesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "gameId" field.
  int? _gameId;
  int get gameId => _gameId ?? 0;
  bool hasGameId() => _gameId != null;

  // "gameName" field.
  String? _gameName;
  String get gameName => _gameName ?? '';
  bool hasGameName() => _gameName != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "gameImage" field.
  String? _gameImage;
  String get gameImage => _gameImage ?? '';
  bool hasGameImage() => _gameImage != null;

  void _initializeFields() {
    _gameId = castToType<int>(snapshotData['gameId']);
    _gameName = snapshotData['gameName'] as String?;
    _status = snapshotData['status'] as String?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _gameImage = snapshotData['gameImage'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('MyGames');

  static Stream<MyGamesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MyGamesRecord.fromSnapshot(s));

  static Future<MyGamesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MyGamesRecord.fromSnapshot(s));

  static MyGamesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MyGamesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MyGamesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MyGamesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MyGamesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MyGamesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMyGamesRecordData({
  int? gameId,
  String? gameName,
  String? status,
  DocumentReference? userRef,
  String? gameImage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'gameId': gameId,
      'gameName': gameName,
      'status': status,
      'userRef': userRef,
      'gameImage': gameImage,
    }.withoutNulls,
  );

  return firestoreData;
}

class MyGamesRecordDocumentEquality implements Equality<MyGamesRecord> {
  const MyGamesRecordDocumentEquality();

  @override
  bool equals(MyGamesRecord? e1, MyGamesRecord? e2) {
    return e1?.gameId == e2?.gameId &&
        e1?.gameName == e2?.gameName &&
        e1?.status == e2?.status &&
        e1?.userRef == e2?.userRef &&
        e1?.gameImage == e2?.gameImage;
  }

  @override
  int hash(MyGamesRecord? e) => const ListEquality()
      .hash([e?.gameId, e?.gameName, e?.status, e?.userRef, e?.gameImage]);

  @override
  bool isValidKey(Object? o) => o is MyGamesRecord;
}

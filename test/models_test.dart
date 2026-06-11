import 'package:flutter_test/flutter_test.dart';
import 'package:loan_management/data/models/loan_model.dart';
import 'package:loan_management/domain/entities/loan.dart';

void main() {
  group('LoanModel', () {
    const testJson = {
      'id': '1',
      'type': 'Personal',
      'amount': 1000.0,
      'weeklyAmount': 100.0,
      'paymentDate': '2026-06-10T00:00:00.000',
      'isPaid': false,
    };

    test('fromJson creates LoanModel correctly', () {
      final model = LoanModel.fromJson(testJson);

      expect(model.id, '1');
      expect(model.type, 'Personal');
      expect(model.amount, 1000.0);
      expect(model.weeklyAmount, 100.0);
      expect(model.isPaid, false);
    });

    test('toJson returns correct map', () {
      final model = LoanModel(
        id: '1',
        type: 'Personal',
        amount: 1000.0,
        weeklyAmount: 100.0,
        paymentDate: DateTime(2026, 6, 10),
        isPaid: false,
      );
      final json = model.toJson();

      expect(json['id'], '1');
      expect(json['type'], 'Personal');
      expect(json['amount'], 1000.0);
      expect(json['weeklyAmount'], 100.0);
      expect(json['isPaid'], false);
    });

    test('fromLoan creates LoanModel from Loan entity', () {
      final loan = Loan(
        id: '2',
        type: 'Business',
        amount: 5000.0,
        weeklyAmount: 500.0,
        paymentDate: DateTime(2026, 6, 11),
        isPaid: true,
      );

      final model = LoanModel.fromLoan(loan);

      expect(model.id, '2');
      expect(model.type, 'Business');
      expect(model.amount, 5000.0);
      expect(model.weeklyAmount, 500.0);
      expect(model.isPaid, true);
    });

    test('copyWithModel creates a copy with updated fields', () {
      final original = LoanModel(
        id: '1',
        type: 'Personal',
        amount: 1000.0,
        weeklyAmount: 100.0,
        paymentDate: DateTime(2026, 6, 10),
        isPaid: false,
      );

      final updated = original.copyWithModel(isPaid: true);

      expect(updated.id, original.id);
      expect(updated.isPaid, true);
    });

    test('Loan entity extends Equatable correctly', () {
      final loan1 = Loan(
        id: '1',
        type: 'Personal',
        amount: 1000.0,
        weeklyAmount: 100.0,
        paymentDate: DateTime(2026, 6, 10),
      );
      final loan2 = Loan(
        id: '1',
        type: 'Personal',
        amount: 1000.0,
        weeklyAmount: 100.0,
        paymentDate: DateTime(2026, 6, 10),
      );

      expect(loan1, loan2);
    });
  });
}

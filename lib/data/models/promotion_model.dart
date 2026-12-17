class PromotionModel {
  final String id;
  final String name;
  final String promoType; // 'NOMINAL', 'PERCENTAGE', 'BUY_X_GET_Y'
  final double discountValue;
  final double minPurchase;
  final String? startDate;
  final String? endDate;
  final bool isActive;

  // BUY_X_GET_Y fields (Customer Loyalty Reward)
  final String? targetProductId;
  final String? targetProductName;
  final int requiredCount;
  final String? rewardProductId;
  final String? rewardProductName;

  PromotionModel({
    required this.id,
    required this.name,
    required this.promoType,
    this.discountValue = 0.0,
    this.minPurchase = 0.0,
    this.startDate,
    this.endDate,
    this.isActive = true,
    this.targetProductId,
    this.targetProductName,
    this.requiredCount = 0,
    this.rewardProductId,
    this.rewardProductName,
  });

  bool get isNominal => promoType == 'NOMINAL';
  bool get isPercentage => promoType == 'PERCENTAGE';
  bool get isBuyXGetY => promoType == 'BUY_X_GET_Y';

  double calculateDiscount(double subtotal) {
    if (!isActive || isBuyXGetY) return 0.0;
    if (subtotal < minPurchase) return 0.0;

    if (startDate != null && startDate!.isNotEmpty) {
      final start = DateTime.tryParse(startDate!);
      if (start != null && DateTime.now().isBefore(start)) return 0.0;
    }
    if (endDate != null && endDate!.isNotEmpty) {
      final end = DateTime.tryParse(endDate!);
      if (end != null && DateTime.now().isAfter(end)) return 0.0;
    }

    if (isNominal) {
      return discountValue > subtotal ? subtotal : discountValue;
    } else {
      final calculated = subtotal * (discountValue / 100.0);
      return calculated > subtotal ? subtotal : calculated;
    }
  }

  factory PromotionModel.fromMap(Map<String, dynamic> map) {
    return PromotionModel(
      id: map['id'] as String,
      name: map['name'] as String,
      promoType: map['promo_type'] as String,
      discountValue: (map['discount_value'] as num? ?? 0.0).toDouble(),
      minPurchase: (map['min_purchase'] as num? ?? 0.0).toDouble(),
      startDate: map['start_date'] as String?,
      endDate: map['end_date'] as String?,
      isActive: (map['is_active'] as int? ?? 1) == 1,
      targetProductId: map['target_product_id'] as String?,
      targetProductName: map['target_product_name'] as String?,
      requiredCount: (map['required_count'] as num? ?? 0).toInt(),
      rewardProductId: map['reward_product_id'] as String?,
      rewardProductName: map['reward_product_name'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'promo_type': promoType,
      'discount_value': discountValue,
      'min_purchase': minPurchase,
      'start_date': startDate,
      'end_date': endDate,
      'is_active': isActive ? 1 : 0,
      'target_product_id': targetProductId,
      'target_product_name': targetProductName,
      'required_count': requiredCount,
      'reward_product_id': rewardProductId,
      'reward_product_name': rewardProductName,
      'created_at': DateTime.now().toIso8601String(),
    };
  }
}

class CustomerPromoEligibility {
  final PromotionModel promo;
  final int purchaseCount;
  final int claimedCount;

  CustomerPromoEligibility({
    required this.promo,
    required this.purchaseCount,
    required this.claimedCount,
  });

  bool get isEligible => promo.requiredCount > 0 && purchaseCount >= promo.requiredCount;
}

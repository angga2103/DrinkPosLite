import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/id_generator.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/promotion_model.dart';
import '../../../data/repositories/pos_repository.dart';
import '../../../data/repositories/product_repository.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/confirmation_dialog.dart';
import '../../widgets/empty_state_view.dart';

class PromoManagementScreen extends StatefulWidget {
  const PromoManagementScreen({super.key});

  @override
  State<PromoManagementScreen> createState() => _PromoManagementScreenState();
}

class _PromoManagementScreenState extends State<PromoManagementScreen> {
  final PosRepository _posRepo = PosRepository();
  final ProductRepository _productRepo = ProductRepository();

  List<PromotionModel> _promos = [];
  List<ProductModel> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final promos = await _posRepo.getAllPromotions();
    final products = await _productRepo.getProducts();
    if (mounted) {
      setState(() {
        _promos = promos;
        _products = products;
        _isLoading = false;
      });
    }
  }

  Future<void> _showPromoForm({PromotionModel? existing}) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final valueCtrl = TextEditingController(
      text: existing != null && !existing.isBuyXGetY
          ? existing.discountValue.toStringAsFixed(0)
          : '',
    );
    final minPurchaseCtrl = TextEditingController(
      text: existing != null ? existing.minPurchase.toStringAsFixed(0) : '0',
    );
    final requiredCountCtrl = TextEditingController(
      text: existing != null && existing.requiredCount > 0
          ? existing.requiredCount.toString()
          : '10',
    );

    String promoType = existing?.promoType ?? 'NOMINAL';
    bool isActive = existing?.isActive ?? true;
    String? targetProductId = existing?.targetProductId ??
        (_products.isNotEmpty ? _products.first.id : null);
    String? rewardProductId = existing?.rewardProductId ??
        (_products.isNotEmpty ? _products.first.id : null);

    final formKey = GlobalKey<FormState>();

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
              left: 20,
              right: 20,
              top: 16,
            ),
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.88,
            ),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.divider,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            existing == null ? 'Tambah Promo Baru' : 'Edit Pengaturan Promo',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(ctx).pop(false),
                        ),
                      ],
                    ),
                    const Divider(height: 16),

                    TextFormField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nama Promo',
                        hintText: 'Contoh: Beli 10 Kopi Gratis 1 Es Teh',
                        prefixIcon: Icon(Icons.local_offer_outlined),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama promo wajib diisi' : null,
                    ),
                    const SizedBox(height: 14),

                    const Text('Jenis Skema Promo', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Potongan Rp'),
                          selected: promoType == 'NOMINAL',
                          selectedColor: AppColors.primaryContainer,
                          onSelected: (_) => setModalState(() => promoType = 'NOMINAL'),
                        ),
                        ChoiceChip(
                          label: const Text('Diskon %'),
                          selected: promoType == 'PERCENTAGE',
                          selectedColor: AppColors.primaryContainer,
                          onSelected: (_) => setModalState(() => promoType = 'PERCENTAGE'),
                        ),
                        ChoiceChip(
                          label: const Text('Beli X Gratis Y (Pelanggan)'),
                          selected: promoType == 'BUY_X_GET_Y',
                          selectedColor: AppColors.secondaryContainer,
                          onSelected: (_) => setModalState(() => promoType = 'BUY_X_GET_Y'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    if (promoType != 'BUY_X_GET_Y') ...[
                      TextFormField(
                        controller: valueCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: promoType == 'NOMINAL' ? 'Nominal Diskon (Rp)' : 'Persentase Diskon (%)',
                          hintText: promoType == 'NOMINAL' ? 'Contoh: 5000' : 'Contoh: 10',
                          prefixIcon: Icon(promoType == 'NOMINAL' ? Icons.payments_outlined : Icons.percent),
                        ),
                        validator: (v) {
                          final val = double.tryParse(v ?? '');
                          if (val == null || val <= 0) return 'Masukkan nilai diskon yang valid';
                          if (promoType == 'PERCENTAGE' && val > 100) return 'Maksimal diskon 100%';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: minPurchaseCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Minimal Belanja (Rp)',
                          hintText: '0 jika tanpa minimal belanja',
                          prefixIcon: Icon(Icons.shopping_bag_outlined),
                        ),
                      ),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.secondary.withValues(alpha: 0.4)),
                        ),
                        child: const Text(
                          'Skema khusus Pelanggan Terdaftar: setiap pembelian produk target akan dihitung otomatis. Saat mencapai batas, notifikasi klaim produk gratis muncul otomatis di kasir.',
                          style: TextStyle(fontSize: 12, color: AppColors.textPrimary, height: 1.4),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_products.isEmpty)
                        const Text(
                          'Belum ada produk terdaftar. Tambahkan produk terlebih dahulu.',
                          style: TextStyle(color: AppColors.danger, fontSize: 12),
                        )
                      else ...[
                        DropdownButtonFormField<String>(
                          value: _products.any((p) => p.id == targetProductId) ? targetProductId : _products.first.id,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Produk yang Harus Dibeli',
                            prefixIcon: Icon(Icons.local_cafe_outlined),
                          ),
                          items: _products
                              .map((p) => DropdownMenuItem(
                                    value: p.id,
                                    child: Text(p.name, overflow: TextOverflow.ellipsis),
                                  ))
                              .toList(),
                          onChanged: (val) => setModalState(() => targetProductId = val),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: requiredCountCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Beli untuk Dapat Gratis (Cup)',
                            hintText: 'Contoh: 10',
                            prefixIcon: Icon(Icons.repeat),
                          ),
                          validator: (v) {
                            final cnt = int.tryParse(v ?? '');
                            if (cnt == null || cnt < 1) return 'Minimal 1 kali pembelian';
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _products.any((p) => p.id == rewardProductId) ? rewardProductId : _products.first.id,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Produk Hadiah Gratis',
                            prefixIcon: Icon(Icons.card_giftcard),
                          ),
                          items: _products
                              .map((p) => DropdownMenuItem(
                                    value: p.id,
                                    child: Text(p.name, overflow: TextOverflow.ellipsis),
                                  ))
                              .toList(),
                          onChanged: (val) => setModalState(() => rewardProductId = val),
                        ),
                      ],
                    ],
                    const SizedBox(height: 10),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Aktifkan Promo Ini', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      value: isActive,
                      activeColor: AppColors.primary,
                      onChanged: (val) => setModalState(() => isActive = val),
                    ),
                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (!formKey.currentState!.validate()) return;
                          if (promoType == 'BUY_X_GET_Y' && _products.isEmpty) return;

                          final targetProd = promoType == 'BUY_X_GET_Y'
                              ? _products.firstWhere((p) => p.id == targetProductId, orElse: () => _products.first)
                              : null;
                          final rewardProd = promoType == 'BUY_X_GET_Y'
                              ? _products.firstWhere((p) => p.id == rewardProductId, orElse: () => _products.first)
                              : null;

                          final promo = PromotionModel(
                            id: existing?.id ?? IdGenerator.generateId(prefix: 'promo'),
                            name: nameCtrl.text.trim(),
                            promoType: promoType,
                            discountValue: promoType == 'BUY_X_GET_Y'
                                ? 0.0
                                : (double.tryParse(valueCtrl.text.trim()) ?? 0.0),
                            minPurchase: promoType == 'BUY_X_GET_Y'
                                ? 0.0
                                : (double.tryParse(minPurchaseCtrl.text.trim()) ?? 0.0),
                            isActive: isActive,
                            targetProductId: targetProd?.id,
                            targetProductName: targetProd?.name,
                            requiredCount: promoType == 'BUY_X_GET_Y'
                                ? (int.tryParse(requiredCountCtrl.text.trim()) ?? 10)
                                : 0,
                            rewardProductId: rewardProd?.id,
                            rewardProductName: rewardProd?.name,
                          );

                          if (existing == null) {
                            await _posRepo.createPromotion(promo);
                          } else {
                            await _posRepo.updatePromotion(promo);
                          }

                          if (ctx.mounted) Navigator.of(ctx).pop(true);
                        },
                        child: Text(existing == null ? 'Simpan Promo Baru' : 'Simpan Perubahan'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );

    if (saved == true) {
      await _loadData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pengaturan promo berhasil disimpan!'), backgroundColor: AppColors.success),
        );
      }
    }
  }

  Future<void> _deletePromo(PromotionModel promo) async {
    final confirm = await ConfirmationDialog.show(
      context,
      title: 'Hapus Promo',
      message: 'Hapus promo "${promo.name}" secara permanen?',
      confirmText: 'Hapus',
      confirmColor: AppColors.danger,
    );
    if (confirm == true) {
      await _posRepo.deletePromotion(promo.id);
      await _loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Manajemen Promo',
      currentRoute: '/promos',
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showPromoForm(),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Promo'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _promos.isEmpty
              ? EmptyStateView(
                  icon: Icons.local_offer_outlined,
                  title: 'Belum Ada Promo',
                  message: 'Buat promo diskon nominal, persentase, atau gratis produk untuk pelanggan setia.',
                  buttonText: 'Buat Promo Pertama',
                  onButtonPressed: () => _showPromoForm(),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                  itemCount: _promos.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final p = _promos[index];
                    final Color badgeColor = p.isBuyXGetY
                        ? AppColors.secondary
                        : (p.isNominal ? AppColors.primary : const Color(0xFF0284C7));
                    final String badgeText = p.isBuyXGetY
                        ? 'LOYALITAS PELANGGAN'
                        : (p.isNominal ? 'POTONGAN RP' : 'DISKON %');

                    final String subtitleText = p.isBuyXGetY
                        ? 'Beli ${p.requiredCount}x ${p.targetProductName ?? "Produk"} -> Gratis 1x ${p.rewardProductName ?? "Hadiah"}'
                        : (p.isNominal
                            ? 'Potongan ${CurrencyFormatter.format(p.discountValue)} • Min. belanja ${CurrencyFormatter.format(p.minPurchase)}'
                            : 'Diskon ${p.discountValue.toStringAsFixed(0)}% • Min. belanja ${CurrencyFormatter.format(p.minPurchase)}');

                    return Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: badgeColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    badgeText,
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
                                  ),
                                ),
                                const Spacer(),
                                Switch(
                                  value: p.isActive,
                                  activeColor: AppColors.primary,
                                  onChanged: (val) async {
                                    await _posRepo.togglePromotionActive(p.id, val);
                                    await _loadData();
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.name,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: p.isActive ? AppColors.textPrimary : AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              subtitleText,
                              style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.4),
                            ),
                            const Divider(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  icon: const Icon(Icons.edit_outlined, size: 16),
                                  label: const Text('Edit'),
                                  onPressed: () => _showPromoForm(existing: p),
                                ),
                                const SizedBox(width: 8),
                                TextButton.icon(
                                  icon: const Icon(Icons.delete_outline, size: 16, color: AppColors.danger),
                                  label: const Text('Hapus', style: TextStyle(color: AppColors.danger)),
                                  onPressed: () => _deletePromo(p),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/device_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/shift_provider.dart';
import '../screens/attendance/attendance_screen.dart';
import '../screens/backup/backup_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/employees/employee_list_screen.dart';
import '../screens/expenses/expense_list_screen.dart';
import '../screens/inventory/inventory_screen.dart';
import '../screens/pos/pos_screen.dart';
import '../screens/products/product_list_screen.dart';
import '../screens/products/promo_management_screen.dart';
import '../screens/purchases/purchase_list_screen.dart';
import '../screens/reports/reports_screen.dart';
import '../screens/settings/about_screen.dart';
import '../screens/settings/printer_settings_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/shifts/shift_screen.dart';
import 'confirmation_dialog.dart';

class AppScaffold extends ConsumerWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final String currentRoute;

  const AppScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.currentUser;
    final shiftState = ref.watch(shiftProvider);
    final hasShift = shiftState.hasActiveShift;

    final bool showOperational =
        (user?.canAccess('products') ?? false) ||
        (user?.canAccess('inventory') ?? false) ||
        (user?.canAccess('purchases') ?? false);

    final bool showFinanceTeam =
        (user?.canAccess('expenses') ?? false) ||
        (user?.canAccess('shifts') ?? false) ||
        (user?.canAccess('reports') ?? false) ||
        (user?.canAccess('employees') ?? false) ||
        (user?.canAccess('attendance') ?? true);

    return Scaffold(
      appBar: AppBar(
        title: Text(title, overflow: TextOverflow.ellipsis),
        actions: [
          // Shift status indicator
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            child: InkWell(
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const ShiftScreen()),
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: hasShift ? AppColors.successContainer : AppColors.dangerContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: hasShift ? AppColors.success : AppColors.danger,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      hasShift ? 'Shift Aktif' : 'Shift Tutup',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: hasShift ? AppColors.success : AppColors.danger,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Lock Button
          IconButton(
            icon: const Icon(Icons.lock_outline, size: 20),
            tooltip: 'Kunci Aplikasi',
            onPressed: () {
              ref.read(authProvider.notifier).lockApp();
            },
          ),
          if (actions != null) ...actions!,
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
        ),
        child: Column(
          children: [
            // Elegant Gradient Header with App Logo & User Profile
            Container(
              padding: const EdgeInsets.fromLTRB(18, 48, 18, 18),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.14),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/drinkcafe_logo.png',
                            width: 44,
                            height: 44,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.local_cafe,
                              size: 32,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              AppConstants.appName,
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'v${AppConstants.appVersion} • Kasir Offline',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.white,
                          child: Text(
                            user != null && user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            user?.name ?? 'Pengguna',
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            user?.role ?? 'CASHIER',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Grouped Navigation Menu List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                children: [
                  _sectionLabel('UTAMA'),
                  _drawerItem(
                    context: context,
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    route: '/dashboard',
                    screen: const DashboardScreen(),
                  ),
                  if (user?.canAccess('pos') ?? true)
                    _drawerItem(
                      context: context,
                      icon: Icons.point_of_sale_rounded,
                      title: 'Kasir / Mulai Jualan',
                      route: '/pos',
                      screen: const PosScreen(),
                    ),

                  if (showOperational) ...[
                    const SizedBox(height: 8),
                    _sectionLabel('OPERASIONAL & STOK'),
                    if (user?.canAccess('products') ?? false) ...[
                      _drawerItem(
                        context: context,
                        icon: Icons.local_cafe_rounded,
                        title: 'Produk & Menu',
                        route: '/products',
                        screen: const ProductListScreen(),
                      ),
                      _drawerItem(
                        context: context,
                        icon: Icons.local_offer_rounded,
                        title: 'Manajemen Promo',
                        route: '/promos',
                        screen: const PromoManagementScreen(),
                      ),
                    ],
                    if (user?.canAccess('inventory') ?? false)
                      _drawerItem(
                        context: context,
                        icon: Icons.inventory_2_rounded,
                        title: 'Stok & Resep',
                        route: '/inventory',
                        screen: const InventoryScreen(),
                      ),
                    if (user?.canAccess('purchases') ?? false)
                      _drawerItem(
                        context: context,
                        icon: Icons.shopping_cart_rounded,
                        title: 'Pembelian Bahan',
                        route: '/purchases',
                        screen: const PurchaseListScreen(),
                      ),
                  ],

                  if (showFinanceTeam) ...[
                    const SizedBox(height: 8),
                    _sectionLabel('KEUANGAN & TIM'),
                    if (user?.canAccess('shifts') ?? false)
                      _drawerItem(
                        context: context,
                        icon: Icons.work_history_rounded,
                        title: 'Shift & Kas',
                        route: '/shifts',
                        screen: const ShiftScreen(),
                      ),
                    if (user?.canAccess('expenses') ?? false)
                      _drawerItem(
                        context: context,
                        icon: Icons.account_balance_wallet_rounded,
                        title: 'Pengeluaran',
                        route: '/expenses',
                        screen: const ExpenseListScreen(),
                      ),
                    if (user?.canAccess('reports') ?? false)
                      _drawerItem(
                        context: context,
                        icon: Icons.bar_chart_rounded,
                        title: 'Laporan Penjualan',
                        route: '/reports',
                        screen: const ReportsScreen(),
                      ),
                    if (user?.canAccess('employees') ?? false)
                      _drawerItem(
                        context: context,
                        icon: Icons.badge_rounded,
                        title: 'Pegawai',
                        route: '/employees',
                        screen: const EmployeeListScreen(),
                      ),
                    if (user?.canAccess('attendance') ?? true)
                      _drawerItem(
                        context: context,
                        icon: Icons.access_time_filled_rounded,
                        title: 'Absensi',
                        route: '/attendance',
                        screen: const AttendanceScreen(),
                      ),
                  ],

                  const SizedBox(height: 8),
                  _sectionLabel('SISTEM & INFO'),
                  if (user?.canAccess('printer') ?? true)
                    _drawerItem(
                      context: context,
                      icon: Icons.print_rounded,
                      title: 'Printer Bluetooth',
                      route: '/printer-settings',
                      screen: const PrinterSettingsScreen(),
                    ),
                  if (user?.canAccess('settings') ?? false)
                    _drawerItem(
                      context: context,
                      icon: Icons.storefront_rounded,
                      title: 'Pengaturan Toko & Logo',
                      route: '/settings',
                      screen: const SettingsScreen(),
                    ),
                  if (user?.canAccess('backup') ?? false)
                    _drawerItem(
                      context: context,
                      icon: Icons.cloud_sync_rounded,
                      title: 'Backup & Restore',
                      route: '/backup',
                      screen: const BackupScreen(),
                    ),
                  _drawerItem(
                    context: context,
                    icon: Icons.volunteer_activism_rounded,
                    title: 'Info Developer & Donasi',
                    route: '/about',
                    screen: const AboutScreen(),
                    pushModal: true,
                  ),
                ],
              ),
            ),

            // Logout & Exit Button
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
              child: InkWell(
                onTap: () async {
                  final confirmed = await ConfirmationDialog.show(
                    context,
                    title: 'Keluar Aplikasi',
                    message: 'Apakah Anda ingin logout dan menutup aplikasi ${AppConstants.appName}?',
                    confirmText: 'Keluar & Tutup',
                    confirmColor: AppColors.danger,
                  );
                  if (confirmed == true) {
                    ref.read(authProvider.notifier).logout();
                    await DeviceService.exitApp();
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.power_settings_new_rounded, color: AppColors.danger, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Keluar & Tutup Aplikasi',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Developer Identity Footer with WhatsApp Link
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: InkWell(
                onTap: () => DeviceService.openWhatsApp(
                  phone: AppConstants.developerContact,
                  message: 'Halo Mas Angga / Mas Ansor, saya pengguna aplikasi ${AppConstants.appName}.',
                ),
                borderRadius: BorderRadius.circular(6),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.chat_rounded, size: 13, color: Color(0xFF128C7E)),
                      SizedBox(width: 5),
                      Text(
                        '${AppConstants.developedByText} • ${AppConstants.developerContact}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF128C7E),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: AppColors.textMuted,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _drawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
    required Widget screen,
    bool pushModal = false,
  }) {
    final isSelected = currentRoute == route;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withValues(alpha: 0.14) : AppColors.background,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
            size: 19,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
        selected: isSelected,
        selectedTileColor: AppColors.primaryContainer.withValues(alpha: 0.55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        dense: true,
        visualDensity: const VisualDensity(vertical: -1),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        onTap: () {
          Navigator.of(context).pop(); // Close drawer
          if (pushModal) {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
          } else if (!isSelected) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => screen),
            );
          }
        },
      ),
    );
  }
}

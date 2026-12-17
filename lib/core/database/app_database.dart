import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../constants/app_constants.dart';
import 'database_schema.dart';
import 'seed_data.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._internal();
  AppDatabase._internal();

  Database? _db;

  /// Allow injecting a database (e.g., in-memory sqlite for tests)
  void setDatabaseForTesting(Database db) {
    _db = db;
  }

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<String> getDatabasePath() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    return p.join(dbFolder.path, AppConstants.dbName);
  }

  Future<Database> _initDatabase() async {
    final path = await getDatabasePath();
    final dbDir = Directory(p.dirname(path));
    if (!await dbDir.exists()) {
      await dbDir.create(recursive: true);
    }

    return await openDatabase(
      path,
      version: AppConstants.dbVersion,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON;');
      },
      onOpen: (db) async {
        try {
          await db.execute('ALTER TABLE stores ADD COLUMN logo_path TEXT;');
        } catch (_) {}
        try {
          await db.execute("ALTER TABLE users ADD COLUMN shift_start_time TEXT DEFAULT '08:00';");
        } catch (_) {}
        try {
          await db.execute("ALTER TABLE users ADD COLUMN shift_end_time TEXT DEFAULT '16:00';");
        } catch (_) {}
        try {
          await db.execute("ALTER TABLE users ADD COLUMN shift_name TEXT DEFAULT 'Shift Pagi';");
        } catch (_) {}
        try {
          await db.execute("ALTER TABLE users ADD COLUMN permissions TEXT DEFAULT '';");
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE attendance ADD COLUMN photo_path TEXT;');
        } catch (_) {}
        try {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS modifier_groups (
              id TEXT PRIMARY KEY,
              name TEXT NOT NULL UNIQUE,
              selection_type TEXT NOT NULL DEFAULT 'SINGLE',
              is_required INTEGER DEFAULT 0,
              display_order INTEGER DEFAULT 0
            );
          ''');
        } catch (_) {}
        try {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS product_modifier_groups (
              product_id TEXT NOT NULL,
              group_name TEXT NOT NULL,
              display_order INTEGER DEFAULT 0,
              PRIMARY KEY (product_id, group_name),
              FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
            );
          ''');
        } catch (_) {}
        try {
          // Normalisasi nama grup bawaan agar seragam
          await db.execute("UPDATE modifiers SET group_name = 'Level Gula' WHERE group_name = 'Gula';");
          await db.execute("UPDATE modifiers SET group_name = 'Level Es Batu' WHERE group_name = 'Es';");
          await db.execute("UPDATE modifiers SET group_name = 'Topping Tambahan' WHERE group_name = 'Topping';");
        } catch (_) {}
        try {
          // Pastikan grup bawaan terdaftar
          await db.execute("INSERT OR IGNORE INTO modifier_groups (id, name, selection_type, is_required, display_order) VALUES ('mod_grp_gula', 'Level Gula', 'SINGLE', 1, 1);");
          await db.execute("INSERT OR IGNORE INTO modifier_groups (id, name, selection_type, is_required, display_order) VALUES ('mod_grp_es', 'Level Es Batu', 'SINGLE', 1, 2);");
          await db.execute("INSERT OR IGNORE INTO modifier_groups (id, name, selection_type, is_required, display_order) VALUES ('mod_grp_topping', 'Topping Tambahan', 'MULTIPLE', 0, 3);");
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE transactions ADD COLUMN queue_number INTEGER DEFAULT 1;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE transactions ADD COLUMN customer_id TEXT;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE transactions ADD COLUMN customer_name TEXT;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE transactions ADD COLUMN customer_phone TEXT;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE transactions ADD COLUMN stamps_earned INTEGER DEFAULT 0;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE transactions ADD COLUMN current_stamps INTEGER DEFAULT 0;');
        } catch (_) {}
        try {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS customers (
              id TEXT PRIMARY KEY,
              name TEXT NOT NULL,
              phone TEXT,
              stamps INTEGER DEFAULT 0,
              total_visits INTEGER DEFAULT 0,
              created_at TEXT NOT NULL
            );
          ''');
          await db.execute('CREATE INDEX IF NOT EXISTS idx_customers_phone ON customers (phone);');
          await db.execute("INSERT OR IGNORE INTO customers (id, name, phone, stamps, total_visits, created_at) VALUES ('cust_default', 'Umum (Default)', '', 0, 0, datetime('now'));");
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE promotions ADD COLUMN target_product_id TEXT;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE promotions ADD COLUMN target_product_name TEXT;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE promotions ADD COLUMN required_count INTEGER DEFAULT 0;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE promotions ADD COLUMN reward_product_id TEXT;');
        } catch (_) {}
        try {
          await db.execute('ALTER TABLE promotions ADD COLUMN reward_product_name TEXT;');
        } catch (_) {}
        try {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS customer_promo_progress (
              id TEXT PRIMARY KEY,
              customer_id TEXT NOT NULL,
              promo_id TEXT NOT NULL,
              purchase_count INTEGER DEFAULT 0,
              claimed_count INTEGER DEFAULT 0,
              updated_at TEXT NOT NULL,
              UNIQUE (customer_id, promo_id),
              FOREIGN KEY (customer_id) REFERENCES customers (id) ON DELETE CASCADE,
              FOREIGN KEY (promo_id) REFERENCES promotions (id) ON DELETE CASCADE
            );
          ''');
        } catch (_) {}
      },
      onCreate: (db, version) async {
        final batch = db.batch();
        for (final query in DatabaseSchema.createTablesQueries) {
          batch.execute(query);
        }
        for (final query in DatabaseSchema.createIndicesQueries) {
          batch.execute(query);
        }
        await batch.commit(noResult: true);

        // Seed default initial data
        await SeedData.populateInitialData(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // Safe migrations - preserve user data
        if (oldVersion < 2) {
          // Future migration handlers
        }
      },
    );
  }

  Future<void> close() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
      _db = null;
    }
  }
}

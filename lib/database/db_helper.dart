import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/favorite.dart';
import '../models/book.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'smartlibrary.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        //TABLE FAVORITES
        await db.execute('''
          CREATE TABLE favorites (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            bookId INTEGER,
            title TEXT,
            author TEXT,
            category TEXT,
            image TEXT,
            status TEXT
          )
        ''');

        //TABLE BUKU
        await db.execute('''
          CREATE TABLE books (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            author TEXT,
            category TEXT,
            image TEXT,
            description TEXT
          )
        ''');
      },
    );
  }

  // CREATE FAVORITE
  Future<void> insertFavorite(Favorite favorite) async {
    final db = await database;
    await db.insert(
      'favorites',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ ALL FAVORITES
  Future<List<Favorite>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('favorites', orderBy: 'id DESC');

    return List.generate(maps.length, (i) {
      return Favorite(
        id: maps[i]['id'],
        bookId: maps[i]['bookId'],
        title: maps[i]['title'],
        author: maps[i]['author'],
        category: maps[i]['category'],
        image: maps[i]['image'],
        status: maps[i]['status'],
      );
    });
  }

  // READ FAVORITES BY STATUS
  Future<List<Favorite>> getFavoritesByStatus(String status) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      where: 'status = ?',
      whereArgs: [status],
      orderBy: 'id DESC',
    );

    return List.generate(maps.length, (i) {
      return Favorite(
        id: maps[i]['id'],
        bookId: maps[i]['bookId'],
        title: maps[i]['title'],
        author: maps[i]['author'],
        category: maps[i]['category'],
        image: maps[i]['image'],
        status: maps[i]['status'],
      );
    });
  }

  // UPDATE FAVORITE
  Future<void> updateFavorite(Favorite favorite) async {
    final db = await database;
    await db.update(
      'favorites',
      favorite.toMap(),
      where: 'id = ?',
      whereArgs: [favorite.id],
    );
  }

  // DELETE FAVORITE
  Future<void> deleteFavorite(int id) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // UPDATE FAVORITE STATUS
  Future<int> updateFavoriteStatus(int id, String status) async {
    final db = await database;
    return await db.update(
      'favorites',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }


  // CREATE BOOK
  Future<void> insertBook(Book book) async {
    final db = await database;
    await db.insert(
      'books',
      {
        'title': book.title,
        'author': book.author,
        'category': book.category,
        'image': book.image,
        'description': book.description,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ SEMUA BUKU
  Future<List<Book>> getBooks() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('books', orderBy: 'id DESC');

    return List.generate(maps.length, (i) {
      return Book(
        id: maps[i]['id'],
        title: maps[i]['title'],
        author: maps[i]['author'],
        category: maps[i]['category'],
        image: maps[i]['image'],
        description: maps[i]['description'],
      );
    });
  }

  // UPDATE BUKU
  Future<void> updateBook(Book book) async {
    final db = await database;
    await db.update(
      'books',
      {
        'title': book.title,
        'author': book.author,
        'category': book.category,
        'image': book.image,
        'description': book.description,
      },
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  // DELETE BUKU
  Future<void> deleteBook(int id) async {
    final db = await database;
    await db.delete(
      'books',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

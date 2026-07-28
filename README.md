# Kutubxona — Kitoblar landing sayti

Bottle (Python micro-framework) + raw SQL (sqlite3) + HTML/CSS templatelar asosida qurilgan.
Rasm va PDF fayllar **local diskda** (`static/uploads/`) saqlanadi, ma'lumotlar esa `books.db` sqlite faylida.

## Loyiha tuzilishi

```
bookstore/
├── app.py                     # Bottle ilovasi, routing, raw SQL
├── books.db                   # Sqlite baza (birinchi ishga tushirishda avtomatik yaratiladi)
├── templates/
│   ├── index.tpl               # Landing page (kitoblar ro'yxati)
│   └── add_book.tpl            # Kitob qo'shish formasi
└── static/
    ├── css/style.css           # Dizayn
    └── uploads/
        ├── covers/              # Yuklangan muqova rasmlari
        └── pdfs/                 # Yuklangan PDF kitoblar
```

## O'rnatish va ishga tushirish

```bash
pip install bottle

python3 app.py
```

Keyin brauzerda oching: **http://localhost:8080**

Server ishga tushganda `books.db` avtomatik yaratiladi (raw SQL bilan, `CREATE TABLE IF NOT EXISTS`).

## Sahifalar

- `GET  /`            — Landing page: barcha kitoblar (rasm, nomi, muallif, sahifa soni, PDF havolasi)
- `GET  /add`         — Yangi kitob qo'shish formasi
- `POST /add`         — Formani qabul qilib, faylni saqlaydi va DB'ga yozadi
- `POST /delete/<id>` — Kitobni (va uning fayllarini) o'chiradi

## Eslatmalar

- Rasm formatlari: jpg, jpeg, png, webp
- Kitob fayli: faqat PDF
- Fayllar nomi `title` + tasodifiy hex kod bilan saqlanadi — bir xil nomli fayllar to'qnashmasligi uchun
- DB'da raw SQL ishlatilgan (SQLAlchemy yo'q) — o'quv maqsadida SQL sintaksisini ko'rish uchun qulay
- Production uchun emas — bu local/o'quv loyihasi (Bottle debug rejimida ishlaydi)

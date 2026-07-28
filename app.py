import os
import sqlite3
import bottle
from bottle import route, run, template, static_file, request, redirect

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DB_PATH = os.path.join(BASE_DIR, "books.db")
COVERS_DIR = os.path.join(BASE_DIR, "static", "uploads", "covers")
PDFS_DIR = os.path.join(BASE_DIR, "static", "uploads", "pdfs")

# Bottle'ga templates/ papkasini qayerdan qidirishni aytamiz
bottle.TEMPLATE_PATH.insert(0, os.path.join(BASE_DIR, "templates"))


# ---------- Database ----------

def get_db():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn


def init_db():
    conn = get_db()
    conn.execute("""
        CREATE TABLE IF NOT EXISTS books (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            author TEXT NOT NULL,
            pages INTEGER NOT NULL,
            cover_filename TEXT,
            pdf_filename TEXT,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    """)
    conn.commit()
    conn.close()


# ---------- Static files (css, uploads) ----------

@route('/static/<filepath:path>')
def serve_static(filepath):
    return static_file(filepath, root=os.path.join(BASE_DIR, "static"))


# ---------- Landing page: kitoblar ro'yxati ----------

@route('/')
def index():
    conn = get_db()
    books = conn.execute(
        "SELECT id, title, author, pages, cover_filename, pdf_filename FROM books ORDER BY id DESC"
    ).fetchall()
    conn.close()
    return template('index', books=books)


# ---------- Yangi kitob qo'shish (forma) ----------

@route('/add')
def add_form():
    return template('add_book', error=None)


@route('/add', method='POST')
def add_book():
    title = request.forms.getunicode('title', '').strip()
    author = request.forms.getunicode('author', '').strip()
    pages = request.forms.getunicode('pages', '').strip()

    cover = request.files.get('cover')
    pdf = request.files.get('pdf')

    # Oddiy validatsiya
    if not title or not author or not pages.isdigit():
        return template('add_book', error="Iltimos, barcha maydonlarni to'g'ri to'ldiring.")

    cover_filename = None
    pdf_filename = None

    if cover and cover.filename:
        ext = os.path.splitext(cover.filename)[1].lower()
        if ext not in ('.jpg', '.jpeg', '.png', '.webp'):
            return template('add_book', error="Rasm formati noto'g'ri (jpg, png, webp bo'lishi kerak).")
        cover_filename = f"{title[:20]}_{os.urandom(4).hex()}{ext}".replace(" ", "_")
        cover.save(os.path.join(COVERS_DIR, cover_filename))

    if pdf and pdf.filename:
        ext = os.path.splitext(pdf.filename)[1].lower()
        if ext != '.pdf':
            return template('add_book', error="Kitob fayli faqat PDF bo'lishi kerak.")
        pdf_filename = f"{title[:20]}_{os.urandom(4).hex()}{ext}".replace(" ", "_")
        pdf.save(os.path.join(PDFS_DIR, pdf_filename))

    conn = get_db()
    conn.execute(
        "INSERT INTO books (title, author, pages, cover_filename, pdf_filename) VALUES (?, ?, ?, ?, ?)",
        (title, author, int(pages), cover_filename, pdf_filename)
    )
    conn.commit()
    conn.close()

    return redirect('/')


# ---------- Kitobni o'chirish ----------

@route('/delete/<book_id:int>', method='POST')
def delete_book(book_id):
    conn = get_db()
    row = conn.execute("SELECT cover_filename, pdf_filename FROM books WHERE id = ?", (book_id,)).fetchone()
    if row:
        if row["cover_filename"]:
            path = os.path.join(COVERS_DIR, row["cover_filename"])
            if os.path.exists(path):
                os.remove(path)
        if row["pdf_filename"]:
            path = os.path.join(PDFS_DIR, row["pdf_filename"])
            if os.path.exists(path):
                os.remove(path)
        conn.execute("DELETE FROM books WHERE id = ?", (book_id,))
        conn.commit()
    conn.close()
    return redirect('/')


if __name__ == '__main__':
    init_db()
    run(host='localhost', port=8080, debug=True, reloader=True)

%# index.tpl - Landing page: kitoblar ro'yxati
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kutubxona | Kitoblar ro'yxati</title>
    <link rel="stylesheet" href="/static/css/style.css">
</head>
<body>

    <header class="hero">
        <nav class="navbar">
            <div class="logo">📚 Kutubxona</div>
            <a href="/add" class="btn btn-primary">+ Kitob qo'shish</a>
        </nav>
        <div class="hero-content">
            <h1>O'zingizga yoqqan kitobni toping</h1>
            <p>Bizning to'plamda turli mualliflarning kitoblari mavjud. Yuklab oling va o'qing.</p>
        </div>
    </header>

    <main class="container">
        <h2 class="section-title">Barcha kitoblar ({{len(books)}})</h2>

        %if not books:
        <div class="empty-state">
            <p>Hozircha kitoblar yo'q.</p>
            <a href="/add" class="btn btn-primary">Birinchi kitobni qo'shing</a>
        </div>
        %else:
        <div class="books-grid">
            %for book in books:
            <div class="book-card">
                <div class="book-cover">
                    %if book['cover_filename']:
                    <img src="/static/uploads/covers/{{book['cover_filename']}}" alt="{{book['title']}}">
                    %else:
                    <div class="no-cover">📖</div>
                    %end
                </div>
                <div class="book-info">
                    <h3 class="book-title">{{book['title']}}</h3>
                    <p class="book-author">{{book['author']}}</p>
                    <p class="book-pages">{{book['pages']}} bet</p>
                    <div class="book-actions">
                        %if book['pdf_filename']:
                        <a href="/static/uploads/pdfs/{{book['pdf_filename']}}" target="_blank" class="btn btn-small btn-primary">PDF ko'rish</a>
                        %else:
                        <span class="btn btn-small btn-disabled">PDF yo'q</span>
                        %end
                        <form action="/delete/{{book['id']}}" method="POST" onsubmit="return confirm('Kitobni o\'chirishni tasdiqlaysizmi?');" style="display:inline;">
                            <button type="submit" class="btn btn-small btn-danger">O'chirish</button>
                        </form>
                    </div>
                </div>
            </div>
            %end
        </div>
        %end
    </main>

    <footer class="footer">
        <p>&copy; 2026 Kutubxona. Local server orqali ishlaydi.</p>
    </footer>

</body>
</html>

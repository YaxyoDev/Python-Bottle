%# add_book.tpl - Yangi kitob qo'shish formasi
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kitob qo'shish | Kutubxona</title>
    <link rel="stylesheet" href="/static/css/style.css">
</head>
<body>

    <header class="hero hero-small">
        <nav class="navbar">
            <div class="logo">📚 Kutubxona</div>
            <a href="/" class="btn btn-primary">← Bosh sahifa</a>
        </nav>
    </header>

    <main class="container">
        <div class="form-wrapper">
            <h2 class="section-title">Yangi kitob qo'shish</h2>

            %if error:
            <div class="alert alert-error">{{error}}</div>
            %end

            <form action="/add" method="POST" enctype="multipart/form-data" class="book-form">
                <div class="form-group">
                    <label for="title">Kitob nomi</label>
                    <input type="text" id="title" name="title" placeholder="Masalan: O'tkan kunlar" required>
                </div>

                <div class="form-group">
                    <label for="author">Muallif</label>
                    <input type="text" id="author" name="author" placeholder="Masalan: Abdulla Qodiriy" required>
                </div>

                <div class="form-group">
                    <label for="pages">Sahifalar soni</label>
                    <input type="number" id="pages" name="pages" placeholder="Masalan: 320" min="1" required>
                </div>

                <div class="form-group">
                    <label for="cover">Muqova rasmi (jpg, png, webp)</label>
                    <input type="file" id="cover" name="cover" accept=".jpg,.jpeg,.png,.webp">
                </div>

                <div class="form-group">
                    <label for="pdf">Kitob fayli (PDF)</label>
                    <input type="file" id="pdf" name="pdf" accept=".pdf">
                </div>

                <button type="submit" class="btn btn-primary btn-full">Saqlash</button>
            </form>
        </div>
    </main>

    <footer class="footer">
        <p>&copy; 2026 Kutubxona. Local server orqali ishlaydi.</p>
    </footer>

</body>
</html>

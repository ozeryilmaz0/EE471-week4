# Week 10 – In-class exercise

| Task | Folder | Tutorial |
|------|--------|----------|
| 1 – Flutter word generator | [`namer_app/`](namer_app) | [Your first Flutter app](https://codelabs.developers.google.com/codelabs/flutter-codelab-first) (sections 3–8) |
| 2 – Django polls backend | [`task2-django/`](task2-django) | [Writing your first Django app](https://docs.djangoproject.com/en/6.0/intro/tutorial01/) (parts 1–7) |

Every codelab section and every tutorial part has its own commit (`git log --oneline -- Week-10`).

## Task 1 – Flutter (`namer_app`)

Flutter 3.47 / Dart 3.13, packages `english_words` and `provider`.

```powershell
cd Week-10\namer_app
flutter pub get
flutter run -d chrome      # or: flutter run -d windows / an Android emulator
flutter test               # widget test: card, Like, Next, Favorites page
```

What the app does:

- `MyAppState` (a `ChangeNotifier`) holds the current `WordPair` and the favorites list.
- **Home** (`GeneratorPage`): `BigCard` shows the pair; **Like** toggles it in favorites, **Next** picks a new one.
- **Favorites** (`FavoritesPage`): lists the liked pairs.
- `NavigationRail` switches pages; it shows labels when the window is at least 600 px wide.

## Task 2 – Django (`task2-django`)

Django 6.0, SQLite.

```powershell
cd Week-10\task2-django
..\..\venv\Scripts\python.exe -m pip install "django>=6.0,<6.1"
..\..\venv\Scripts\python.exe manage.py migrate
..\..\venv\Scripts\python.exe manage.py createsuperuser
..\..\venv\Scripts\python.exe manage.py runserver 8000
..\..\venv\Scripts\python.exe manage.py test polls   # 10 tests
```

Add a question with choices in the admin (`/admin/`) before calling the endpoints below.

| Method | URL | Result |
|--------|-----|--------|
| GET | `/polls/` | Latest five published questions |
| GET | `/polls/<id>/` | Voting form (404 for missing or future questions) |
| POST | `/polls/<id>/vote/` | `choice=<choice id>` → 302 redirect to results |
| GET | `/polls/<id>/results/` | Vote counts |
| GET | `/admin/` | Customized admin ("Polls Administration") |

### curl

```powershell
curl.exe -i http://127.0.0.1:8000/polls/
curl.exe -i http://127.0.0.1:8000/polls/1/
curl.exe -i http://127.0.0.1:8000/polls/999/
# Vote: fetch the CSRF cookie first, then post with the token
curl.exe -s -c cookies.txt http://127.0.0.1:8000/polls/1/ -o NUL
$token = (Select-String -Path cookies.txt -Pattern "csrftoken\s+(\S+)").Matches[0].Groups[1].Value
curl.exe -i -b cookies.txt -H "X-CSRFToken: $token" -H "Referer: http://127.0.0.1:8000/polls/1/" -d "choice=1" http://127.0.0.1:8000/polls/1/vote/
curl.exe http://127.0.0.1:8000/polls/1/results/
```

### Postman

Import [`task2-django/polls.postman_collection.json`](task2-django/polls.postman_collection.json).
Run **Get CSRF cookie** before **Vote**; it stores the token in a collection variable.

### What each part added

1. Project `mysite`, app `polls`, first view and URLconf.
2. `Question` / `Choice` models, migrations, admin registration.
3. `detail`, `results`, `vote` views, templates, `get_object_or_404`, `polls:` URL namespace.
4. Voting form with CSRF, `F("votes") + 1`, redirect after POST, generic `ListView` / `DetailView`.
5. Fix for `was_published_recently` on future dates, hide future questions, 10 tests.
6. `static/polls/style.css` and a background image.
7. Admin fieldsets, `Choice` inline, list display / filter / search, custom site header.

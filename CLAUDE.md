# CSV → PostgreSQL Loader Agent

Projekt: automatyczny import danych z plików CSV do bazy PostgreSQL, uruchamiany przez cron.
Główna odpowiedzialność: **mapowanie kolumn CSV → kolumny DB**, walidacja, logowanie i idempotentny load.

---

## Tech Stack

- **Python 3.12** (środowisko główne)
- **PostgreSQL** (baza docelowa)
- **psycopg2** lub **asyncpg** jako sterownik DB
- **pandas** do parsowania CSV
- **pydantic v2** do walidacji schematu i mapowania
- **python-dotenv** do konfiguracji środowiskowej
- **cron** (systemowy) jako scheduler
- **loguru** do logowania (zamiast stdlib logging)

---

## Struktura projektu

```
.
├── CLAUDE.md
├── .env                        # sekrety — NIE commitować
├── .env.example                # szablon zmiennych środowiskowych
├── config/
│   └── column_mappings/        # pliki YAML z mapowaniem kolumn per CSV
│       ├── employees.yaml
│       └── salaries.yaml
├── src/
│   ├── loader.py               # główny punkt wejścia (uruchamia cron)
│   ├── mapper.py               # logika mapowania kolumn CSV → DB
│   ├── validator.py            # walidacja wierszy przed insertem
│   ├── db.py                   # połączenie i operacje na PostgreSQL
│   └── utils.py                # helpery (hash wiersza, dedup itp.)
├── logs/                       # logi runs — .gitignore ten folder
├── tests/
│   ├── test_mapper.py
│   ├── test_validator.py
│   └── fixtures/               # przykładowe CSV i snapshoty DB
└── requirements.txt
```

---

## Format mapowania kolumn (YAML)

Każdy plik CSV ma swój plik `config/column_mappings/<nazwa>.yaml`.
**Mapowanie jest jednostronne: CSV → DB.**

```yaml
# config/column_mappings/employees.yaml
table: employees
source_file_pattern: "employees_*.csv"   # glob do dopasowania pliku
encoding: utf-8
delimiter: ";"

columns:
  - csv: "Nazwisko i imię"
    db: full_name
    type: str
    required: true

  - csv: "Nr pracownika"
    db: employee_id
    type: int
    required: true
    unique_key: true           # używany do dedup (ON CONFLICT)

  - csv: "Data zatrudnienia"
    db: hire_date
    type: date
    format: "%d.%m.%Y"        # format daty z pliku źródłowego
    required: true

  - csv: "Etat"
    db: work_fraction
    type: decimal
    required: false
    default: 1.0

  - csv: "Kod działu"
    db: department_code
    type: str
    required: false
    transform: uppercase       # opcjonalne transformacje: uppercase, strip, strip_zeros
```

---

## Zasady kodowania

- **Zawsze używaj pydantic v2** do definicji schematu mapowania (nie własne dataclassy)
- **Nigdy nie używaj `SELECT *`** — zawsze jawne kolumny
- **Inserting jest idempotentny** — używaj `INSERT ... ON CONFLICT (unique_key) DO UPDATE`
- **Transakcje**: każdy plik CSV ładuj w jednej transakcji; rollback na błędzie całego pliku
- **Typy**: rzutowanie typów (`int`, `date`, `decimal`) musi się odbywać w `validator.py`, nie w SQL
- **Nie modyfikuj schemy DB** — tylko odczyt schemy przez `information_schema` jeśli potrzebne
- Kod w języku **angielskim** (zmienne, komentarze w kodzie); logi i wiadomości błędów mogą być po polsku
- Linie kodu max **120 znaków**
- Używaj **f-stringów**, nie `.format()` ani `%`

---

## Komendy robocze

```bash
# Uruchom loader ręcznie dla konkretnego pliku
python src/loader.py --file data/employees_2026_03.csv --mapping config/column_mappings/employees.yaml

# Uruchom dla wszystkich plików pasujących do wzorca
python src/loader.py --all

# Sprawdź mapowanie bez zapisu do DB (dry-run)
python src/loader.py --file data/employees_2026_03.csv --dry-run

# Uruchom testy
pytest tests/ -v

# Sprawdź typy
mypy src/

# Lint
ruff check src/
```

---

## Konfiguracja crona

```cron
# Uruchamiaj o 02:00 każdej nocy
0 2 * * * /usr/bin/python3 /opt/csv-loader/src/loader.py --all >> /opt/csv-loader/logs/cron.log 2>&1
```

Zmienna środowiskowa `CSV_LOADER_ENV=production` musi być ustawiona w środowisku cron.

---

## Zmienne środowiskowe (`.env`)

```dotenv
DB_HOST=localhost
DB_PORT=5432
DB_NAME=hr_db
DB_USER=loader_user
DB_PASSWORD=***

CSV_INPUT_DIR=/data/incoming/csv
CSV_ARCHIVE_DIR=/data/archive/csv
CSV_ERROR_DIR=/data/error/csv
LOG_LEVEL=INFO
```

---

## Logika mapowania — jak działa `mapper.py`

1. Wczytaj plik YAML dla danego CSV
2. Zbuduj słownik `{ csv_column_name → ColumnMapping(db_col, type, transform...) }`
3. Dla każdego wiersza CSV: iteruj po zdefiniowanych kolumnach, **ignoruj kolumny CSV spoza mappingu**
4. Zastosuj `transform` jeśli jest (uppercase, strip, strip_zeros)
5. Rzutuj typ (`type`) — błąd rzutowania → wiersz trafia do rejection log z informacją o kolumnie
6. Sprawdź `required` — brak wartości → rejection
7. Zwróć listę słowników `{ db_column: value }` gotowych do insertu

**WAŻNE**: mapper nie zna struktury tabeli w DB — opiera się wyłącznie na pliku YAML.
Jeśli kolumna DB z mappingu nie istnieje w tabeli → psycopg2 rzuci wyjątek → całościowy rollback.

---

## Obsługa błędów

- Błąd parsowania pliku CSV → loguj i przenieś do `CSV_ERROR_DIR`, kontynuuj z następnym plikiem
- Błąd połączenia DB → zatrzymaj wszystkie runny, wyjdź z kodem 1 (cron dostanie alert)
- Błędny wiersz (walidacja/rzutowanie) → zapisz do rejection logu `logs/rejected_YYYY-MM-DD.log`, wstaw pozostałe
- Po udanym załadowaniu → przenieś plik do `CSV_ARCHIVE_DIR`

---

## Pętla weryfikacji po każdej zmianie

Po każdej modyfikacji kodu **ZAWSZE** uruchom w tej kolejności:

```bash
pytest tests/ -v          # 1. testy jednostkowe
mypy src/                 # 2. typy
ruff check src/           # 3. lint
python src/loader.py --file tests/fixtures/sample.csv --dry-run  # 4. smoke test
```

Nie zgłaszaj zmiany jako gotowej jeśli którykolwiek krok nie przejdzie.

---

## Zakres prac do dokończenia

- [ ] **Mapowanie kolumn** — `mapper.py` wymaga dokończenia logiki transformacji i obsługi `default`
- [ ] Testy jednostkowe dla `mapper.py` z fixture'ami CSV zawierającymi edge-case'y (puste komórki, złe daty)
- [ ] Dry-run mode zwracający podgląd 10 pierwszych wierszy po mapowaniu
- [ ] Rejection log z numerem wiersza źródłowego i nazwą kolumny która nie przeszła walidacji

---

## Czego NIE robić

- NIE używaj ORM (SQLAlchemy) — projekt jest prosty, surowy SQL wystarczy
- NIE hardcoduj nazw kolumn w kodzie Python — WSZYSTKO pochodzi z YAML
- NIE usuwaj pliku CSV po błędzie — zawsze przenieś do `CSV_ERROR_DIR`
- NIE committuj `.env` ani plików z danymi osobowymi
- NIE modyfikuj schemy PostgreSQL w ramach tego projektu

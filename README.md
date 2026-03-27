# Daimler CSV → PostgreSQL Loader

Automatyczny import danych z plików CSV (dane z taśmy produkcyjnej Daimler) do bazy PostgreSQL.
Uruchamiany cyklicznie przez cron co N minut.

---

## Wymagania

- Python 3.12+
- PostgreSQL (działająca instancja z dostępem sieciowym)
- Systemowy cron

---

## Instalacja na nowym serwerze

### 1. Sklonuj repozytorium

```bash
cd /opt
git clone <adres-repo> daimler_loader
cd daimler_loader
```

### 2. Utwórz i aktywuj virtualenv

```bash
python3 -m venv venv
source venv/bin/activate
pip install pandas psycopg2-binary python-dotenv loguru
```

### 3. Skonfiguruj plik `.env`

Utwórz plik `.env` w katalogu `/opt/daimler_loader/` i uzupełnij dane:

```bash
nano /opt/daimler_loader/.env
```

Zawartość pliku `.env` — **tu wpisujesz adresy bazy i ścieżki do plików CSV**:

```dotenv
# ── Połączenie z bazą PostgreSQL ──────────────────────────────
# Format: host=ADRES dbname=NAZWA user=UŻYTKOWNIK password=HASŁO port=PORT
PG_DSN=host=10.0.0.50 dbname=gedia user=loader password=TwojeHaslo port=5432

# Schemat i tabela docelowa w PostgreSQL
DB_SCHEMA=production
DB_TABLE=daimler_process_log
DB_STATE_TABLE=csv_load_state

# ── Ścieżki do katalogów z plikami CSV ───────────────────────
# Katalog wejściowy — tu loader szuka nowych plików CSV
CSV_INPUT_DIR=/srv/production/daimler

# Katalog archiwum — po udanym załadowaniu plik trafia tutaj (opcjonalne)
CSV_ARCHIVE_DIR=/srv/production/archive

# Katalog błędów — pliki z błędami trafiają tutaj (opcjonalne)
CSV_ERROR_DIR=/srv/production/errors

# ── Pozostałe ustawienia ─────────────────────────────────────
# Maks. wiek pliku w dniach (starsze są pomijane, 0 = brak limitu)
FILE_MAX_AGE_DAYS=2

# Poziom logowania: DEBUG, INFO, WARNING, ERROR
LOG_LEVEL=INFO

# Katalog na logi (domyślnie: /opt/daimler_loader/logs)
LOG_DIR=/opt/daimler_loader/logs

# Interwał crona w minutach (używany przez install_cron.py)
CRON_INTERVAL_MINUTES=5

# Nadpisanie nazw kolumn (opcjonalne), format: clean_nazwa=pg_nazwa,...
COLUMN_OVERRIDES=
```

### 4. Utwórz tabelę w PostgreSQL

Wykonaj skrypt SQL na serwerze bazodanowym:

```bash
psql -h ADRES_BAZY -U loader -d gedia -f "/opt/daimler_loader/01_create_tables (1).sql"
```

### 5. Utwórz katalogi na pliki CSV

```bash
mkdir -p /srv/production/daimler
mkdir -p /srv/production/archive
mkdir -p /srv/production/errors
```

Ścieżki muszą odpowiadać temu, co wpisałeś w `.env`.

### 6. Zainstaluj zadanie cron

```bash
python /opt/daimler_loader/install_cron.py
```

To automatycznie doda wpis do crontab, np. uruchamianie co 5 minut.
Interwał możesz zmienić w `.env` (`CRON_INTERVAL_MINUTES`).

Alternatywnie, ręcznie:

```bash
crontab -e
# Dodaj linię:
*/5 * * * * /opt/daimler_loader/cron_wrapper.sh >> /opt/daimler_loader/logs/cron.log 2>&1
```

---

## Uruchamianie ręczne

```bash
# Załaduj wszystkie pliki z katalogu CSV_INPUT_DIR
python incremental_loader.py --all

# Załaduj konkretny plik
python incremental_loader.py /ścieżka/do/pliku.csv

# Podgląd bez zapisu do bazy (dry-run)
python incremental_loader.py --dry-run --all

# Wyłącz filtr wieku plików (załaduj też stare)
python incremental_loader.py --all --max-age 0
```

---

## Logi

Logi zapisywane są w katalogu `logs/` (domyślnie `/opt/daimler_loader/logs/`):

- `loader_YYYY-MM-DD.log` — szczegółowy log loadera
- `cron.log` — wyjście z zadania cron

---

## Jak to działa

1. Cron co N minut uruchamia `cron_wrapper.sh`
2. Wrapper odpala `incremental_loader.py --all`
3. Loader skanuje `CSV_INPUT_DIR` w poszukiwaniu plików `*.csv`
4. Dla każdego pliku: sprawdza wiek, czyta stan z tabeli `csv_load_state`, ładuje tylko nowe wiersze
5. Insert przez `INSERT ... ON CONFLICT DO NOTHING` (idempotentny)
6. Po sukcesie aktualizuje stan w `csv_load_state`

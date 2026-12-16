# Check a meal substitution

**Railway catering** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3204) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#check-a-meal-substitution)

**Does the replacement match the menu label?** A train menu lists a backup when a dish sells out. Staff need a review list when the substitute changes the advertised food category.

Picture a printed menu connected to a second card behind it. Compare the two category labels before suggesting a swap.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-check-a-meal-substitution.git
cd example-check-a-meal-substitution
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | backup | diet |
| --- | --- | --- |
| Pasta | Rice | Plant |
| Rice | NULL | Plant |
| Soup | Fish | Plant |
| Fish | NULL | Mixed |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.meals` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, backup
FROM unishop.meals
WHERE backup IS NOT NULL
ORDER BY id;
```

Pasta points to Rice and Soup points to Fish. Each has a backup, but the names alone don't confirm the category.

### 2. Answer the question

```sql
SELECT a.id, b.id
FROM unishop.meals a
JOIN unishop.meals b ON a.backup = b.id
WHERE a.diet <> b.diet;
```

Link the backup to its card and keep different labels. Soup and Fish need review. Pasta and Rice share a category.

```json
[
  {
    "a.id": "Soup",
    "b.id": "Fish"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

A matching menu label does not verify ingredients. Use this exercise only to find category changes.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.

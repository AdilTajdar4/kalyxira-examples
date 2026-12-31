<div align="center">

# kalyxira-examples

**Real programs written in the Kalyxira programming language, each with the output it actually produced.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Language: Kalyxira](https://img.shields.io/badge/language-Kalyxira-6d5dfc.svg)](https://kalyxira.com)
[![Examples verified: 12](https://img.shields.io/badge/examples%20verified-12%20programs-2ea44f.svg)](#examples)
[![Kalyxira version](https://img.shields.io/badge/verified%20with-Kalyxira%205.0.1-0b7285.svg)](#running-the-examples)

</div>

![Terminal showing real output from the sales report, Urdu text and MCP server examples](assets/terminal.png)

Kalyxira is a programming language created by Adil Tajdar. It reads like plain English, has built-in tools for data, statistics and machine learning, handles Urdu and Roman Urdu text as Unicode, and can also be written with Roman Urdu or Urdu keywords.

This repository is a showcase of what the language can do. It contains **12 programs in 10 folders**, covering data pipelines, machine learning, Urdu text, algorithms, SQLite, parallel work, offline data agents, an MCP server, exact money arithmetic and the language packs. Every program was run with **Kalyxira 5.0.1**, and the output captured from that run is committed next to it as `expected_output.txt`. Nothing here is mocked or hand-written output.

> **About running the code:** the Kalyxira interpreter is not distributed from this repository, and this repository does not contain any Kalyxira source code. You can read every program and its recorded output here without installing anything. To run the programs yourself you need a Kalyxira installation.

## Examples

| # | Example | What it shows |
|---|---|---|
| 01 | [Sales report](examples/01-sales-report/) | CSV loading, filling missing values, computed columns, group-by totals and averages, filters, bar charts, correlation and result lineage |
| 02 | [House price model](examples/02-house-price-model/) | A built-in `mind` that trains a regression model, scores it on held-out rows, explains predictions, checks quality with `guard`, and saves and reloads the model |
| 03 | [Urdu and Roman Urdu text](examples/03-urdu-text/) | Unicode Urdu word splitting, word frequency, keywords, a search skill, text similarity for Urdu and Roman Urdu, and UTF-8 file round-trips |
| 04 | [Algorithms](examples/04-algorithms/) | Recursion, Euclid's GCD, the sieve of Eratosthenes, binary search, quicksort and the Collatz sequence |
| 05 | [SQLite library catalogue](examples/05-sqlite-library/) | A built-in in-memory SQLite database: inserts, parameterised queries, joins, aggregates and a transaction |
| 06 | [Parallel prime counting](examples/06-parallel-primes/) | `parallel_map` across several ranges, plus background jobs with `spawn` and `wait` |
| 07 | [Offline data agents](examples/07-data-agents/) | Agents that answer plain-English questions about a table, and a team of two agents working together |
| 08 | [MCP server](examples/08-mcp-server/) | A Model Context Protocol server over standard input/output with three tools, written in Kalyxira |
| 09 | [Exact money](examples/09-exact-money/) | Exact decimal arithmetic for PKR bills, compared with floating point, and big integers such as 2^100 |
| 10 | [Language packs](examples/10-language-packs/) | The same program written with English, Roman Urdu (`mode roman-urdu`) and Urdu (`mode urdu`) keywords |

## A taste of the language

Group a cleaned sales table by city and draw a bar chart ([01-sales-report](examples/01-sales-report/sales_report.kx)):

```
cell by_city <- clean
    gather by city
    total revenue
    highest revenue first

by_city then report
by_city then chart bars
```

```text
Report (by_city: 4 rows, 2 columns):
  city | revenue
  Islamabad | 70950
  Karachi | 52300
  Lahore | 44300
  Peshawar | 19360
Chart (by_city — revenue):
  Islamabad | ############################## 70950
  Karachi   | ###################### 52300
  Lahore    | ################### 44300
  Peshawar  | ######## 19360
```

Train a model and ask it for a prediction with an uncertainty interval ([02-house-price-model](examples/02-house-price-model/house_price_model.kx)):

```
mind prices <- houses
    learns price_lakh
    sees size_sqft, bedrooms, age_years, distance_km

prices ask price_lakh with size_sqft 1500, bedrooms 3, age_years 5, distance_km 8
prices trust
```

```text
prices.price_lakh -> 140.39 (90% interval: 126.78 to 153.99)
prices trust: 98.7% (held-out R2: 98.7%, 90% conformal interval: +/-13.603, RMSE: 5.638, model: linear regression, train: 48, unseen: 12)
```

Urdu text is split into words and counted ([03-urdu-text](examples/03-urdu-text/urdu_text.kx)):

```
cell line <- "اردو زبان پاکستان کی قومی زبان ہے۔ اردو میں لکھنا آسان ہے، اور اردو سب سمجھتے ہیں۔"
cell words <- tokens(line)
show "Words: {length(words)}"
show word_freq(line)
```

```text
Words: 17
{اردو: 3, زبان: 2, ہے: 2, پاکستان: 1, کی: 1, قومی: 1, میں: 1, لکھنا: 1, آسان: 1, اور: 1, سب: 1, سمجھتے: 1, ہیں: 1}
```

The same grading program in the Roman Urdu language pack ([10-language-packs](examples/10-language-packs/roman_urdu.kx)):

```
mode roman-urdu
hunar grade leta marks
    chuno marks
        80 ya zyada: give "A"
        60 ya zyada: give "B"
        40 ya zyada: give "C"
        baqi: give "Fail"
```

```text
Ayesha: 92 marks, grade A
Bilal: 74 marks, grade B
Hamza: 58 marks, grade C
Sana: 35 marks, grade Fail
Average marks: 64.75
```

## Running the examples

These commands are for people who have Kalyxira installed. The command is the same on every example:

```bash
git clone https://github.com/AdilTajdar4/kalyxira-examples.git
cd kalyxira-examples/examples/01-sales-report
kalyxira run sales_report.kx
```

Each example folder is self-contained, so run a program from inside its own folder (the programs open their data files by relative path). The MCP server reads requests from standard input:

```bash
cd examples/08-mcp-server
kalyxira run server.kx < requests.jsonl
```

To run every program and compare its output with the committed `expected_output.txt` files:

```bash
./run_all.sh --check
```

The script uses `kalyxira` from your `PATH`. If the interpreter is somewhere else, point to it with `KALYXIRA=/path/to/kalyxira ./run_all.sh --check`. It prints one `OK` or `FAIL` line per program and exits with a non-zero status if anything differs. If Kalyxira is not installed it says so and exits with status 2. Without `--check`, the script rewrites the `expected_output.txt` files from a fresh run.

Without Kalyxira, you can still read any recorded output directly, for example:

```bash
cat examples/01-sales-report/expected_output.txt
```

### What was verified

All 12 programs were run with Kalyxira 5.0.1 on Linux x86-64, and `./run_all.sh --check` passed for every one of them. The outputs were also checked again from a fresh clone of this repository.

## Repository layout

```text
examples/
  01-sales-report/        sales_report.kx, data/orders.csv, expected_output.txt
  02-house-price-model/   house_price_model.kx, data/houses.csv, expected_output.txt
  03-urdu-text/           urdu_text.kx, expected_output.txt
  04-algorithms/          algorithms.kx, expected_output.txt
  05-sqlite-library/      sqlite_library.kx, expected_output.txt
  06-parallel-primes/     parallel_primes.kx, expected_output.txt
  07-data-agents/         data_agents.kx, data/orders.csv, expected_output.txt
  08-mcp-server/          server.kx, requests.jsonl, expected_output.txt
  09-exact-money/         exact_money.kx, expected_output.txt
  10-language-packs/      english.kx, roman_urdu.kx, urdu.kx, one expected output each
assets/terminal.png       real output from examples 01, 03 and 08
run_all.sh                runs every program and checks its output
```

The datasets are small synthetic tables made for these examples.

## Notes

- Examples 04, 05, 06 and 08 use Kalyxira's classic syntax (`function`, `print`, `for`), and the others use the English-like v5 syntax (`skill`, `show`, `each`). Kalyxira 5.0.1 runs both.
- The MCP server stops when its input ends. It answers `initialize`, `ping`, `tools/list` and `tools/call`, ignores notifications, and returns a JSON-RPC error for unknown methods or tools.
- Programs run in Kalyxira's safe mode by default. None of the examples here needs network access or permission to start other programs.

## License

[MIT](LICENSE) © 2026 Adil Tajdar

## Author

**Adil Tajdar**, Senior Data Scientist & Founder of Kalyxira

[Website](https://kalyxira.com) · [LinkedIn](https://www.linkedin.com/in/adil-tajdar-521b91241) · [GitHub](https://github.com/AdilTajdar4) · [Kaggle](https://www.kaggle.com/adiltajdar)

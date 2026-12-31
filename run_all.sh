#!/usr/bin/env bash
# Runs every example with the Kalyxira interpreter and records its output.
# Usage: ./run_all.sh            (records outputs into expected_output.txt)
#        ./run_all.sh --check    (compares outputs with expected_output.txt)
set -u
KX="${KALYXIRA:-kalyxira}"
if ! command -v "$KX" >/dev/null 2>&1; then
  echo "Kalyxira interpreter not found: '$KX'. Install Kalyxira or set KALYXIRA=/path/to/kalyxira."
  exit 2
fi
cd "$(dirname "$0")"
mode="${1:-record}"
fail=0
run_one() {
  dir="$1"; file="$2"; out="$3"; shift 3
  ( cd "$dir" && "$KX" run "$file" "$@" ) > "$dir/.actual" 2>&1
  code=$?
  if [ "$mode" = "--check" ]; then
    if [ $code -ne 0 ]; then echo "FAIL $dir/$file (exit $code)"; fail=1
    elif diff -u "$dir/$out" "$dir/.actual" >/dev/null; then echo "OK   $dir/$file"
    else echo "FAIL $dir/$file (output differs)"; diff -u "$dir/$out" "$dir/.actual"; fail=1; fi
  else
    mv "$dir/.actual" "$dir/$out"
    echo "recorded $dir/$out (exit $code)"
  fi
  rm -f "$dir/.actual"
}
run_one examples/01-sales-report sales_report.kx expected_output.txt
run_one examples/02-house-price-model house_price_model.kx expected_output.txt
run_one examples/03-urdu-text urdu_text.kx expected_output.txt
run_one examples/04-algorithms algorithms.kx expected_output.txt
run_one examples/05-sqlite-library sqlite_library.kx expected_output.txt
run_one examples/06-parallel-primes parallel_primes.kx expected_output.txt
run_one examples/07-data-agents data_agents.kx expected_output.txt
( cd examples/08-mcp-server && "$KX" run server.kx < requests.jsonl ) > examples/08-mcp-server/.actual 2>&1
code=$?
if [ "$mode" = "--check" ]; then
  if [ $code -ne 0 ]; then echo "FAIL examples/08-mcp-server/server.kx (exit $code)"; fail=1
  elif diff -u examples/08-mcp-server/expected_output.txt examples/08-mcp-server/.actual >/dev/null; then echo "OK   examples/08-mcp-server/server.kx"
  else echo "FAIL examples/08-mcp-server/server.kx (output differs)"; diff -u examples/08-mcp-server/expected_output.txt examples/08-mcp-server/.actual; fail=1; fi
else
  mv examples/08-mcp-server/.actual examples/08-mcp-server/expected_output.txt
  echo "recorded examples/08-mcp-server/expected_output.txt (exit $code)"
fi
rm -f examples/08-mcp-server/.actual
run_one examples/09-exact-money exact_money.kx expected_output.txt
run_one examples/10-language-packs english.kx expected_output_english.txt
run_one examples/10-language-packs roman_urdu.kx expected_output_roman_urdu.txt
run_one examples/10-language-packs urdu.kx expected_output_urdu.txt
exit $fail

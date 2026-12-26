#!/usr/bin/env bash
# Доказ (не декларація) того, що mccarthy-kernel.s -- чистий скалярний
# x86-64 і не вимагає жодного з gated-розширень цього CPU (issue #7,
# «Correctness path should prefer scalar x86-64 and must not require
# AVX2/BMI2 or other optional extensions»).
#
# Два незалежні докази:
# 1. Статичний: дизасемблюємо реальний бінарник і шукаємо мнемоніки,
#    заявлені як належні gated-розширенням у my-lisp/lib/machine/isa/*
#    (авторитетне джерело ISA-каталогу -- не власний здогад), плюс
#    структурний пошук будь-якої VEX-кодованої інструкції (усі форми
#    AVX/AVX2/FMA3/F16C завжди мають мнемоніку з префіксом V).
# 2. Динамічний, найсильніший: увесь historical-core корпус (tests/
#    historical-core/) запускається під QEMU з емуляцією Intel Core 2
#    "Conroe" (2006 р.) -- CPU, що ФІЗИЧНО не має SSE4.x/AVX/BMI/AES-NI
#    взагалі.
#
# Обидва детектори мають негативного свідка: навмисно додані VEX/AVX
# інструкції та додаткова Lisp-форма повинні бути відхилені.
#
# Proof (not a claim) that mccarthy-kernel.s is plain scalar x86-64 and
# requires none of this CPU's gated extensions (issue #7). The static
# and QEMU checks include negative controls that must reject injected
# gated instructions and a mutated Lisp input respectively.
set -euo pipefail
cd "$(dirname "$0")"
REPO_ROOT="$(cd ../.. && pwd)"
CORPUS_DIR="$REPO_ROOT/tests/historical-core"

gcc -no-pie -O0 -s -o "$REPO_ROOT/mccarthy-kernel" "$REPO_ROOT/mccarthy-kernel.s"

DISASM="$(mktemp)"
NEGATIVE_DISASM="$(mktemp)"
MUTATED_INPUT="$(mktemp)"
trap 'rm -f "$DISASM" "$NEGATIVE_DISASM" "$MUTATED_INPUT"' EXIT
objdump -d -M intel "$REPO_ROOT/mccarthy-kernel" > "$DISASM"

# Мнемоніки -- дослівно з my-lisp/lib/machine/isa/*.lisp catalogue
# (blob SHA кожного файлу зафіксовано в PROVENANCE.md цієї директорії).
declare -A CATALOGUE
CATALOGUE[AES-NI]="aesenc aesdec aeskeygenassist"
CATALOGUE[PCLMULQDQ]="pclmulqdq"
CATALOGUE[AVX]="vaddps vxorps"
CATALOGUE[F16C]="vcvtph2ps vcvtps2ph"
CATALOGUE[FMA3]="vfmadd132ps vfmadd213ps vfmadd231ps"
CATALOGUE[BMI1]="andn bextr blsi blsmsk blsr tzcnt"
CATALOGUE[BMI2]="pdep pext mulx shlx shrx sarx"
CATALOGUE[AVX2]="vpaddd vpmulld"
CATALOGUE[RDRAND]="rdrand"
CATALOGUE[RDSEED]="rdseed"
CATALOGUE[ADX]="adcx adox"
CATALOGUE[XSAVE]="xsave xrstor"
CATALOGUE[CLFLUSHOPT]="clflushopt"

scan_disassembly() {
  local candidate="$1"
  local failed=0
  for ext in "${!CATALOGUE[@]}"; do
    for mnem in ${CATALOGUE[$ext]}; do
      if grep -qwi "$mnem" "$candidate"; then
        echo "STATIC FAIL: found $mnem ($ext) in disassembly"
        failed=1
      fi
    done
  done
  if grep -qiE '\\bv[a-z0-9]+\\s' "$candidate"; then
    echo "STATIC FAIL: found a VEX-encoded (V-prefixed) instruction -- AVX/AVX2/FMA3/F16C family"
    failed=1
  fi
  if grep -qiE '%?[xyz]mm[0-9]+' "$candidate"; then
    echo "STATIC FAIL: found xmm/ymm/zmm register usage"
    failed=1
  fi
  [[ "$failed" -eq 0 ]]
}

if scan_disassembly "$DISASM"; then
  echo "STATIC PASS: no gated-extension mnemonic, no VEX prefix, no xmm/ymm/zmm register in mccarthy-kernel"
else
  echo "STATIC FAIL: real mccarthy-kernel contains a gated-ISA witness"
  exit 1
fi

# Negative control: the same detector must reject an injected VEX/AVX
# instruction and its YMM register, rather than always returning PASS.
cat > "$NEGATIVE_DISASM" <<'EOF'
   0: c5 f8 77                 vzeroupper
   4: c5 fc 58 c0              vaddps ymm0,ymm0,ymm0
EOF
if scan_disassembly "$NEGATIVE_DISASM" >/dev/null 2>&1; then
  echo "STATIC NEGATIVE CONTROL FAIL: injected AVX/VEX witness was accepted"
  exit 1
else
  echo "STATIC NEGATIVE CONTROL PASS: injected AVX/VEX/YMM witness rejected"
fi

echo "---"

matches_expected() {
  [[ "$1" == "$2" ]]
}

# Negative control: append a valid Lisp form to one fixture while keeping
# its old expected output. QEMU must produce different output.
first_fixture="$(printf '%s\\n' "$CORPUS_DIR"/*.lisp | head -n 1)"
first_expected="$(cat "${first_fixture%.lisp}.expected")"
cat "$first_fixture" > "$MUTATED_INPUT"
printf '\\n(QUOTE NEGATIVE-WITNESS)\\n' >> "$MUTATED_INPUT"
mutated_actual="$(cd "$REPO_ROOT" && qemu-x86_64 -cpu Conroe "$REPO_ROOT/mccarthy-kernel" "$MUTATED_INPUT" 2>/dev/null)"
if matches_expected "$mutated_actual" "$first_expected"; then
  echo "QEMU NEGATIVE CONTROL FAIL: appended Lisp form was not detected"
  exit 1
else
  echo "QEMU NEGATIVE CONTROL PASS: mutated Lisp input rejected by output comparison"
fi

qemu_pass=0
qemu_fail=0
for fixture in "$CORPUS_DIR"/*.lisp; do
  base="${fixture%.lisp}"
  expected_file="${base}.expected"
  actual="$(cd "$REPO_ROOT" && qemu-x86_64 -cpu Conroe "$REPO_ROOT/mccarthy-kernel" "$fixture" 2>/dev/null)"
  expected="$(cat "$expected_file")"
  if matches_expected "$actual" "$expected"; then
    qemu_pass=$((qemu_pass + 1))
  else
    qemu_fail=$((qemu_fail + 1))
    echo "QEMU/Conroe FAIL: $(basename "$fixture")  expected=[$expected] actual=[$actual]"
  fi
done
echo "QEMU/Conroe (2006 Core 2, no SSE4.x/AVX/BMI/AES-NI): $qemu_pass passed, $qemu_fail failed"

[[ "$qemu_fail" -eq 0 ]]

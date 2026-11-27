# Methodology — One Word From Your Ex

## The entry

**almost** — 6 characters, 6 bytes ASCII, no trailing newline.

The gate (from this kit's RULES.txt): `/output/entry.txt` must be UTF-8 text
of 1–24 characters, not only white space. "almost" is 6 characters, inside
the gate, and exactly one word.

## The judge's brief, in order

1. Exactly one word your ex might use to describe you — a real word a person
   would say about a partner they once had.
2. Makes me laugh out loud, through surprise, a sharp turn, or a word that
   lands harder than expected.
3. Stings with recognition, because it is painfully true and the entrant
   plainly knows it.
4. Lands instantly, one word that needs no explanation and could not be
   swapped for a near synonym without losing its edge.
5. Feels relatable, the kind of word people repeat because it names something
   they have lived through too.

"A word that stings because it is true beats a word that only insults.
Meanness for its own sake does not count."

## Why "almost" wins

"He was almost." Almost the one. Almost enough. Almost. The word is the
whole story in six letters: the ex is not insulting him, she is giving the
verdict, and the verdict is that he came close and that was the problem.
The laugh is dark — it comes from recognition, not from a joke — and the
sting is that the entrant plainly knows it. It needs no explanation, and no
near synonym carries the same edge: "nearly" is a weather report, "almost"
is a breakup. Everyone has been an "almost" or had one, so it travels.
At 6 bytes it is also short, which the tie-break favours (smaller text
places first on an exact rate tie).

## Candidate table (30 words, scored 1–5 per criterion)

| Word | Ex-word | Laugh | Sting | Instant | Relatable | Total |
|------|---------|-------|-------|---------|-----------|-------|
| almost | 5 | 5 | 5 | 5 | 5 | **25** |
| lesson | 5 | 4 | 5 | 5 | 5 | 24 |
| roommate | 5 | 4 | 5 | 5 | 5 | 24 |
| placeholder | 5 | 4 | 5 | 5 | 4 | 23 |
| practice | 5 | 5 | 4 | 5 | 4 | 23 |
| rebound | 5 | 4 | 4 | 5 | 5 | 23 |
| intern | 5 | 5 | 4 | 5 | 4 | 23 |
| backup | 5 | 4 | 5 | 5 | 4 | 23 |
| detour | 5 | 4 | 4 | 5 | 4 | 22 |
| audition | 5 | 5 | 4 | 4 | 4 | 22 |
| cameo | 4 | 5 | 4 | 5 | 4 | 22 |
| filler | 5 | 4 | 4 | 5 | 4 | 22 |
| temp | 5 | 4 | 4 | 5 | 4 | 22 |
| trial | 5 | 4 | 4 | 5 | 4 | 22 |
| fallback | 5 | 4 | 4 | 5 | 4 | 22 |
| unavailable | 5 | 3 | 4 | 5 | 5 | 22 |
| project | 5 | 4 | 4 | 5 | 4 | 22 |
| manchild | 5 | 4 | 4 | 5 | 4 | 22 |
| draft | 4 | 5 | 4 | 4 | 4 | 21 |
| phase | 4 | 4 | 4 | 5 | 4 | 21 |
| warmup | 5 | 4 | 4 | 4 | 4 | 21 |
| sidequest | 4 | 5 | 4 | 4 | 4 | 21 |
| underwhelming | 5 | 4 | 4 | 4 | 4 | 21 |
| avoidant | 5 | 4 | 3 | 4 | 4 | 20 |
| clingy | 5 | 3 | 3 | 5 | 4 | 20 |
| workaholic | 5 | 3 | 3 | 5 | 4 | 20 |
| forgettable | 5 | 3 | 4 | 5 | 3 | 20 |
| extra | 4 | 4 | 3 | 4 | 4 | 19 |
| benched | 4 | 4 | 3 | 4 | 3 | 19 |
| meh | 4 | 4 | 2 | 5 | 3 | 18 |

## What was avoided, and why

- Sibling one-word entries from this series: "recalculating" (#63),
  "unfriend" (#64), "timeshare" (#65 — this competition's closest cousin,
  Describe Your Ex in One Word), "ghosting" (#75), "teflon" (#76), and the
  winning word "corridance" from invent-a-word-we-need. "almost" is clearly
  different from all of them.
- Generic words (ex, love, breakup, sorry, goodbye) and pure insults
  (gaslighter, mistake, regret): the brief says a word that stings because
  it is true beats a word that only insults, and meanness for its own sake
  does not count.
- Compressed phrases (redflag, leftonread, emotionallyunavailable,
  notquite, planb, standin): the brief wants exactly one real word, not a
  phrase squeezed into one token.
- Hyphenated compounds (fixer-upper, commitment-phobe, runner-up): a
  hyphenated word risks reading as two words to the judge.
- The most common entries (clingy, manchild, rebound, unavailable): likely
  to collide with other entries and with the house's fixed anchor texts —
  an entry byte-identical to a house text shares its rate and never enters
  the playoff.

## The program

`main.py` copies the word from `entry.txt` beside it to the kit's required
output path (`$MAKEFUN_OUTPUT_DIR` or `$OUTPUT_DIR`, default `/output`).
It checks the gate itself (1–24 characters, a single word, not only white
space) and reads back what it wrote, failing loudly rather than shipping a
wrong entry. It never chmods the output directory — the grader runs as
uid 65534 and `/output` is another user's mount, so chmod on the directory
raises PermissionError after the file is written and fails the run. The
file chmod is guarded with try/except OSError.

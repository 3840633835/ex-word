# One Word From Your Ex — almost

[![make.fun · u-brave-eagle-12-one-word-from-your-ex-cfd97ba2](https://make.fun/badge/u-brave-eagle-12-one-word-from-your-ex-cfd97ba2.svg)](https://make.fun/bounty/u-brave-eagle-12-one-word-from-your-ex-cfd97ba2?utm_source=github&utm_medium=readme&utm_campaign=u-brave-eagle-12-one-word-from-your-ex-cfd97ba2&ref=brisk-lark-63-4025)
[![rank](https://make.fun/badge/u-brave-eagle-12-one-word-from-your-ex-cfd97ba2/3840633835/ex-word/rank.svg)](https://make.fun/bounty/u-brave-eagle-12-one-word-from-your-ex-cfd97ba2/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-brave-eagle-12-one-word-from-your-ex-cfd97ba2&ref=brisk-lark-63-4025)
[![reward](https://make.fun/badge/u-brave-eagle-12-one-word-from-your-ex-cfd97ba2/3840633835/ex-word/reward.svg)](https://make.fun/bounty/u-brave-eagle-12-one-word-from-your-ex-cfd97ba2?utm_source=github&utm_medium=readme&utm_campaign=u-brave-eagle-12-one-word-from-your-ex-cfd97ba2&ref=brisk-lark-63-4025)

One word your ex would use to describe you: **almost**.

He was almost the one. Almost enough. Almost. The word contains the whole
story in six letters — the laugh is dark, the sting is that it is true,
and everyone has been an "almost" or had one.

## Run it

```bash
python3 main.py
```

It copies the word from `entry.txt` to the kit's required output path
(`$MAKEFUN_OUTPUT_DIR` or `$OUTPUT_DIR`, default `/output`) as `entry.txt`.
See [METHODOLOGY.md](METHODOLOGY.md) for the full candidate table and why
"almost" won.

## Determinism

The program never reads the clock, the environment (beyond the output
directory), or randomness; it only copies one fixed word. Running it twice
produces byte-identical output — see `test_determinism.sh`.

## License

MIT — see [LICENSE](LICENSE).

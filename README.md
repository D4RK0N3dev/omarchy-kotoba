# Kotoba 言葉

A Japanese word of the day for the [Omarchy](https://omarchy.org) bar.

![Kotoba](preview.png)

The bar shows today's word and its reading. Click it for the romaji, the
meaning and an example sentence. There are 367 everyday words, roughly JLPT N5
to N4, so none repeats within a year. Everyone sees the same word on the same
day. It works offline and needs a font with Japanese characters, such as Noto Sans CJK.

## Install

```bash
omarchy plugin add https://github.com/D4RK0N3dev/omarchy-kotoba.git --enable
```

## Languages

Meanings and examples are in English. With the shell set to Polish, Polish is
shown too. To turn Polish on or off yourself, set `polish` on the widget's entry
in `~/.config/omarchy/shell.json`:

```json
{ "id": "d4rk0n3.kotoba", "polish": true }
```

## Reading in the bar

Long words show without their reading, so the bar doesn't get crowded; the
popup always has it. To always show or always hide it, add `"reading": true` or
`"reading": false` to the same entry.

## Kanji, hiragana or katakana

Set `script` to choose how words are written:

```bash
omarchy bar set d4rk0n3.kotoba script kana
```

| `script` | 水 (water) | コーヒー (coffee) |
|---|---|---|
| `kanji` (default) | 水 みず | コーヒー |
| `kana`: no kanji, each word in its usual kana | みず | コーヒー |
| `hiragana`: everything in hiragana | みず | こーひー |
| `katakana`: everything in katakana | ミズ | コーヒー |

For beginners, `kana` is the best start: it is how the words are really written,
just without kanji.

![Kotoba without kanji](assets/kana.png)

## Remove

```bash
omarchy plugin remove d4rk0n3.kotoba
```

Found a mistake in a word or sentence? Please open an issue.

## Goes well with

- [Murasaki](https://github.com/D4RK0N3dev/omarchy-murasaki-theme): the dark violet theme this was made for
- [Kanji Workspaces](https://github.com/D4RK0N3dev/omarchy-kanji-workspaces): workspaces numbered 一 to 十

## License

[MIT](LICENSE)

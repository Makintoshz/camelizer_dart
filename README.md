# Camelizer Dart

العربية: [README.ar.md](README.ar.md)

A small Dart script that fixes badly named code in Flutter & Dart projects.

Some projects use `SCREAMING_SNAKE_CASE` for constants, variables and enum values (`MAX_RETRY_COUNT`, `GUEST_USER`).\
The script renames them to the `lowerCamelCase` style that Dart recommends (`maxRetryCount`, `guestUser`) and updates every place they are used.

What it renames, inside the `lib` folder:
- `const` and `final` names written in capitals (including `static` ones inside classes)
- enum values

It lists every change first and only edits the files after you answer `y`.

> [!WARNING]
> **Disclaimer:** Camelizer Dart is provided **"as is", without any warranty** of any kind.\
> The authors and contributors are **not liable** for any damage, loss of data, or any other harm or loss arising from using or being unable to use this software.\
> You use it at your own risk.

## Usage

Copy `snake_to_camel.dart` to the root of the project you want to fix (next to its `lib` folder), then run:

```bash
dart run snake_to_camel.dart
```

The files are changed in place, so commit or back up the project first.\
Text inside strings and comments is left as it is; only code changes, including interpolations such as `$NAME` and `${NAME}` inside strings.

### Try it

This repository ships a sample file, [lib/main.dart](lib/main.dart), full of badly named constants and enum values.\
Run the command above in this folder to see the script at work.

## Python version

A Python version of this script is also available: [camelizer_python](https://github.com/Makintoshz/camelizer_python).

## License

Copyright (c) 2026 Makintoshz.\
Licensed under the [GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0).\
The software is provided as is, without warranty; see the disclaimer above.

## Support me

If this project helped you, you can support it here:

- **Bitcoin (BTC):** `bc1qzygngwzmvtm8ec3lufxn38p5le37yncst0ptme`
- **Ethereum (ETH):** `0xf657Bc52bb3eFC44276f521aa947229c92A22651`
- **USDT (TRON / TRC20):** `TSnDYLQnwF9uBwj1p9N1chL8EYbwgWjRhS`
- **PayPal:** https://www.paypal.com/ncp/payment/TMERR4EV3MGXG
- **Ko-fi:** https://ko-fi.com/makintoshz

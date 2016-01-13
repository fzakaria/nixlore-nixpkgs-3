From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platformio: 2.7 -> 2.7.1
Date: Wed, 13 Jan 2016 17:50:46 +0000
Message-ID: <12366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12366
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Initial support for Arduino Zero board (issue #356)
Added support for completions to Atom text editor using .clang_complete
Generate default targets for supported IDE (CLion, Eclipse IDE, Emacs, Sublime Text, VIM): Build, Clean, Upload, Upload SPIFFS image, Upload using Programmer, Update installed platforms and libraries (issue #427)
Updated Teensy Arduino Framework to 1.27 (issue #434)
Fixed uploading of EEPROM data using uploadeep target for Atmel AVR development platform
Fixed project generator for CLion IDE (issue #422)
Fixed package shasum validation on Mac OS X 10.11.2 (issue #429)
Fixed CMakeLists.txt add_executable has only one source file (issue #421)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12366
base-commit: f9d166350d90cfa82bf0ab5d58226793d6d717ee

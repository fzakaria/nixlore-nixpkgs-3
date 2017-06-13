From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run arm-none-eabi-gdb-py executable
Date: Tue, 13 Jun 2017 07:02:35 +0000
Message-ID: <26545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26545
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Problem while loading shared library `libpython2.7.so.1.0` (maybe need patchelf-related fix).

### Steps to reproduce

```
$ arm-none-eabi-gdb-py
arm-none-eabi-gdb-py: error while loading shared libraries: libpython2.7.so.1.0: cannot open shared object file: No such file or directory
```

## Technical details

* Package: gcc-arm-embedded
* System: 17.03.1298.5bafc71b61 (Gorilla)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.03.1298.5bafc71b61"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26545

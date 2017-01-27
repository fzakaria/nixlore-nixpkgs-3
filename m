From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use localedef
Date: Fri, 27 Jan 2017 02:51:01 +0000
Message-ID: <22192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22192
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried to create new locale, but `localedef` fails hard.
```
$ localedef -i ru_RU -f CP1251 ru_RU.CP1251 --add-to-archive $PWD/locale-archive
cannot create temporary file: /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib/locale/locale-archive.wPgnbS: No such file or directory
```

@vrthra has investigated into this issue in https://github.com/NixOS/nixpkgs/issues/15910, but without proper resolution.

## Technical details

* System: NixOS: 16.09.773.b8ede35
* Nixpkgs version: "16.09.773.b8ede35"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22192

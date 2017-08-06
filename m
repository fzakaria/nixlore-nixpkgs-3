From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Staging: Qt lconvert is broken
Date: Sun, 06 Aug 2017 07:57:00 +0000
Message-ID: <27975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building a Qt program that needs `lconvert` the following error occurs

```
/nix/store/knx5p5bj909x2cbn1gqgfmwhp5ynxiri-qttools-5.9.1-dev/bin/lconvert: error while loading shared libraries: libQt5Xml.so.5: cannot open shared object file: No such file or directory
```

### Steps to reproduce

`nix-build -A libsForQt5.kconfig`

## Technical details

- Nixpkgs staging at fdd07f62e8eb4e80b47172707ee7c8a0d7dbf428


cc @ttuegel @periklis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27975

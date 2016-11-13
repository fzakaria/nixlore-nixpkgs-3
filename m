From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xonotic-0.8.1: fatal error: zlib.h: No such file or directory
Date: Sun, 13 Nov 2016 16:46:09 +0000
Message-ID: <20388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20388
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot install Xonotic 0.8.1 game.

### Steps to reproduce

Running
```shell
nix-env -iA nixos.xonotic
```
ends with
```
../../../fs.c:118:18: fatal error: zlib.h: No such file or directory
```

## Technical details

* NixOS: `16.09.1024.c859ea0 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `16.09.1024.c859ea0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20388

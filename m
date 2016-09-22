From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kiwix build failure: cannot find libctpp2
Date: Thu, 22 Sep 2016 07:49:04 +0000
Message-ID: <18835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18835
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-build -A kiwix
checking for ctpp2/CTPP2GlobalDefines.h... yes
checking for _init in -lctpp2... no
configure: error: cannot find libctpp2
builder for ‘/nix/store/jcmifdl06ym01kh4x4m2waxrnf4zqwlv-kiwix-0.9.drv’ failed with exit code 1
error: build of ‘/nix/store/jcmifdl06ym01kh4x4m2waxrnf4zqwlv-kiwix-0.9.drv’ failed
```
### Steps to reproduce

```
nix-build -A kiwix
```
## Technical details
- System: Gentoo
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: a28b8ec7713d3a01637aebf7dd42cba737abd5d3 (17.03pre-git)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18835

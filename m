From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea/pycharm: Fonts not rendering properly
Date: Fri, 07 Apr 2017 09:24:52 +0000
Message-ID: <24702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24702
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Pycharm and its IDEA siblings are unusable on my system, as there is an issue with the font rendering
![snapshot3](https://cloud.githubusercontent.com/assets/3287933/24794034/a93f775a-1b73-11e7-89f9-5d962e709ceb.png)
![snapshot4](https://cloud.githubusercontent.com/assets/3287933/24794246/64d05fc0-1b74-11e7-8f7a-0fe3123cc6f5.png)

### Steps to reproduce

`nix-shell -p idea.pycharm-community --run pycharm-community`
produces a window that does not show most of the letters correctly.

## Technical details

* System: openSUSE 13.2 (Harlequin) (x86_64)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre105089.e94437d1ed"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24702

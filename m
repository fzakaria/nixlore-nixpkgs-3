From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pharo broken on 17.03
Date: Sat, 01 Apr 2017 20:20:12 +0000
Message-ID: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am not able to run Pharo on NixOS with the 17.03 channel. Running `pharo-launcher` I get a segmentation fault with a long backtrace ([gist](https://gist.github.com/lukego/29cffe9b514b569049f7691ad7a602b7)). (Stack overflow?)

I also tried running the latest Pharo 5 VM from pharo.org (`Pharo-50771.image`) using the `pharo-spur-vm-x` from nixpkgs and this failed with a different error ([gist](https://gist.github.com/5d86fc3c9b6c8f25a807fab309b874fb)).

Any ideas @DamienCassou?

## Technical details

* System: NixOS 16.03.1349.dda40aa8d1 (Emu)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03.873.0c041520c3.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24541

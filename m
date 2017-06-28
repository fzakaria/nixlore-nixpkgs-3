From: "ohmree" <ohmree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't figure out how to install pip programs
Date: Wed, 28 Jun 2017 15:37:37 +0000
Message-ID: <26933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26933
X-GitHub-Login: ohmree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'd like to install [pywal](https://github.com/dylanaraps/pywal) but the installation says to install it using `pip`. I can't seem to install it.


### Steps to reproduce
`pip` does not exist on `$PATH` even though I installed `nixos.python` and `python` brings up the python 2.7 REPL.


## Technical details

* System: NixOS: `17.09`
* Nix version: `1.11.10`
* Nixpkgs version: `17.09pre109180.0d4431cfe9`
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26933

From: "paspanag" <paspanag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qmake fails because mkspec is unpopulated
Date: Sat, 07 Jan 2017 03:39:27 +0000
Message-ID: <21728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21728
X-GitHub-Login: paspanag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have a derivation with qtbase qmakeHook as buildinputs. When I use the $QMAKE qmake, there 
\_\_nix_qt5\_\_/mkspecs is empty.

edit. my derivation has  dontUseQmakeConfigure = true;

* System: 17.03pre98383.7ee897a
* Nix version: 1.11.5
* Nixpkgs version: 17.03pre98383.7ee897a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21728

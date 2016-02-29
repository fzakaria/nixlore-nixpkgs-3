From: "anojo" <anojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stellarium broken?
Date: Mon, 29 Feb 2016 20:31:22 +0000
Message-ID: <13582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13582
X-GitHub-Login: anojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux rui-pc 4.1.17 #1-NixOS SMP Sun Jan 31 19:23:48 UTC 2016 x86_64 GNU/Linux
- System: 16.03.git.2e5ca9a (Emu)
- Nix version: nix-env (Nix) 1.11.1
- Nixpkgs version: 16.09.git.2e5ca9a
## Describe your issue here

Stellarium builds but doesn't open. Only shows the splash screen for a second and then it closes. 

> Intializing basic GL shaders... 
> qrc:/qml/main.qml:3:1: plugin cannot be loaded for module "Qt.labs.shaders": The plugin '/nix/store/akr4y271r7r8fakz1jp6q9a83gzwm8nj-qtquick1-5.5.1/lib/qt5/imports/Qt/labs/shaders/libqmlshadersplugin.so' uses incompatible Qt library. (5.5.1) [release]
> [1]    32765 segmentation fault  stellarium

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13582

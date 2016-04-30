From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smplayer: Could not find qmake configuration file linux-g++.
Date: Sat, 30 Apr 2016 14:31:26 +0000
Message-ID: <15107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15107
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using unstable channel and refuses to rebuild due to smplayer error.

Could not find qmake configuration file linux-g++.
Error processing project file: /tmp/nix-build-smplayer-16.1.0.drv-0/smplayer-16.1.0/src/smplayer.pro
Makefile:43: recipe for target 'src/smplayer' failed
make: **\* [src/smplayer] Error 3
### Steps to reproduce

Use unstable branch. Add smplayer to nix packages.
## Technical details

16.03.616.4ac4b35 (Emu)
nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15107

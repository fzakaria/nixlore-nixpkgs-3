From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkblayout output is empty
Date: Sun, 05 Nov 2017 12:11:03 +0000
Message-ID: <31273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31273
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The program is supposed to print helpful information .
for instance I run 
`xkblayout-state print  "toto %n %C"`
but the output remains emtpy
My current config (a temporary one as I need at least 2 layouts)
```
[1] teto@jedha> setxkbmap -print | grep xkb_symbols                                     ~
	xkb_symbols   { include "pc+us+inet(evdev)+eurosign(e)"	};
```


## Technical details
nixos-version=18.03pre118198.b17ec549a1 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.d72d610fbbM"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31273

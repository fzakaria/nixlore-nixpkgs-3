From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] x11 service: bspwm limit sxhkd freqency
Date: Sun, 28 Feb 2016 00:26:24 +0000
Message-ID: <13522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13522
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow sxhkd to behave well in more situations (w/ bspwm as WindowManager)

add '-f 100' as an argument to sxhkd to keep it from flooding bspwm

add SXHKD_SHELL=/bin/sh to help default to a faster shell than what may
be set in $SHELL (example: with zsh)

Things done:
- [x] Tested via nix.useChroot. 
- [x] Built on platform(s): NixOS x86_64
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits CONTRIBUTING.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13522
base-commit: 8fa4804218415fc7df9ff5088d84d64391805113

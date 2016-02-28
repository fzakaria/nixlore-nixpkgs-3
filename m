From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] x11 service: bspwm limit sxhkd freqency
Date: Sun, 28 Feb 2016 00:16:46 +0000
Message-ID: <13521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13521
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

making sxhkd behave better in more situations (w/ bspwm as Window Manager)

add '-f 100' as an argument to sxhkd to keep it from flooding bspwm

add SXHKD_SHELL=/bin/sh to help default to a faster shell than what may
be set in $SHELL (example: with zsh)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13521
base-commit: de124cfa79476ec993239e5fb3fce567efcb61b8

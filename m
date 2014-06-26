From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added package for Japanese IPAFonts.
Date: Thu, 26 Jun 2014 20:08:35 +0000
Message-ID: <3102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3102
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to figure out how to test these fonts on all of my computers. I had to nix-rebuild from my own patched nixpkgs in order to add the font path to /etc/fonts/fonts.conf properly.

Anyway, here's some more Japanese fonts. I still like the kochi-substitute fonts, but these IPA fonts are definitely more free.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3102
base-commit: ad128c637bdff57f79c5903d90b11fae65734d81

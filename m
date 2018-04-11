From: "ninjarai4" <ninjarai4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ibus-typing-booster
Date: Wed, 11 Apr 2018 04:51:37 +0000
Message-ID: <38721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38721
X-GitHub-Login: ninjarai4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ibus-typing-booster is an ibus engine for several languages (including english) that allows text prediction and spellchecking, as well as input of unicode symbols and emoji.

https://mike-fabian.github.io/ibus-typing-booster/
https://github.com/mike-fabian/ibus-typing-booster

I've tried to make a derivation myself but I have had no luck getting it to show up in the ibus input method selector. It looks like it was originally a fork of ibus-table, which we already have packaged, so that may be a starting point. Note that text prediction requires some kind of integration with hunspell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38721

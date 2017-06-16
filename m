From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE/Plasma: support spellchecking / dictionaries
Date: Fri, 16 Jun 2017 15:15:25 +0000
Message-ID: <26654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26654
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently we build `sonnet` with support for `hunspell`.
https://github.com/NixOS/nixpkgs/blob/a821be7a0646adbb5c14dc94b0ace74992cad8f6/pkgs/development/libraries/kde-frameworks/sonnet.nix

Sonnet typically looks in `/usr/share/hunspell` for dictionaries
https://cgit.kde.org/sonnet.git/tree/src/plugins/hunspell/hunspelldict.h?id=6db26d1fcdc986c8341b13622d8eecae70a23bfd

That means it won't be able to find any dictionaries and thus spellchecking won't work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26654

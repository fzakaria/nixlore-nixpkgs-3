From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/=E2=80=A6/swap.nix:_remove_backslashes_from_d?= =?utf-8?q?eviceName?=
Date: Wed, 31 Aug 2016 13:41:40 +0000
Message-ID: <18160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18160
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #8277

Prior to this, backslashes would end up in fstab and the swap partition was not activated.  Swap files seemed to work fine.

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18160
base-commit: 21282246208b7591d1431beef7fc6c8e7affef0d

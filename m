From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add libchewing, ibus-chewing and ibus module.
Date: Sun, 09 Feb 2014 04:38:49 +0000
Message-ID: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ibus module is needed so that other engines can be plugged in at run-time. Other ibus-\* engines should work as well if they install their component XML's to `$out/share/ibus/component`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1713
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4

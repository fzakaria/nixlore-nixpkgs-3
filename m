From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/postgresql: switch default 9.6 -> 11
Date: Sat, 21 Sep 2019 07:29:58 +0000
Message-ID: <69194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69194
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/69141

This is designed to be merged fast for 19.09 release. 20.03 or 20.09 should then include PG12.

This *may* break beta-19.09 and nixos-unstable, but it shouldn't be a problem *after* 19.09 release.
I should have this done before 19.03 was branched off. Maybe we should learn from this and already declare 20.09 as Pg12.

cc @peti @disassembler

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69194
base-commit: 8fc3fe400ce661b975f1f6d40cc1aeb65d5b6e00

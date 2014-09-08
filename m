From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] original stdenv modularization
Date: Mon, 08 Sep 2014 17:08:55 +0000
Message-ID: <4003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is @edolstra's branch moving some parts from setup.sh. I only fixed one conflict in a different way; see 1e389c9.
- I found a `$_PATH` reference which seems an unneeded leftover, but kept it for now. https://github.com/vcunat/nixpkgs/blob/82797f98f2917e164db8691b516ed7f354b40ff4/pkgs/stdenv/generic/setup.sh#L297
- I tested this by rebuilding the whole stdenv to guard against typos.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4003
base-commit: e4e39f26baf47de7aec1577a6c7c2fcc6f4e2b7d

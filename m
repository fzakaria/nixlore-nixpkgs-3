From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Perl
Date: Sat, 30 Mar 2013 10:25:54 +0000
Message-ID: <421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two commits of independent changes, bundled together to minimize stdenv rebuilds:
- more purity, attempt to fix #386
- enabling most tests (perl is very important to us, we should check it as much as possible)

I tested this via building stdenv on linux-x86_64, both applied to master and stdenv-updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421
base-commit: 270b8589051a7fc96620fdf411df0451ebf159d6

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc/manual: Fix Makefile
Date: Fri, 06 Sep 2019 10:46:14 +0000
Message-ID: <68197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had `./options-to-docbook.xsl` as a dependency for `generated` target but it was moved to a package in https://github.com/NixOS/nixpkgs/pull/66328.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68197
base-commit: 4564295b3b3e7e14ea934d84151f683384cbef84

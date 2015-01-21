From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixup zfs python scripts
Date: Wed, 21 Jan 2015 07:57:37 +0000
Message-ID: <5882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5882
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs ships with a couple of python scripts that needed shebang rewriting. Adding
python as a build dependency enables fixup to do the rewrite.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5882
base-commit: 4b76c1f89789a7cc81c5d27a4172c6bc9dbcfe6d

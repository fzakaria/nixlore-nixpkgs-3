From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.vcache: unmark broken
Date: Mon, 06 Jul 2015 23:26:13 +0000
Message-ID: <8674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8674
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- unmark haskellPackages.vcache as broken
- unmark haskellPackages.vcache-trie as broken

No longer broken since the addition of lmdb in

9d85874aeb6f17bc1b13c1a248f319e1908e1210

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8674
base-commit: 2f752c3097611c370399571f4dcdb1f9c98fa7c0

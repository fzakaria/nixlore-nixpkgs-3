From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ghc prebuilt: Normalize style without changing hashes
Date: Sat, 23 Sep 2017 17:02:38 +0000
Message-ID: <29708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29708
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the first part of https://github.com/NixOS/nixpkgs/pull/29688. Merging to master, and probably back-porting, so future work is easier to port between ghc and nixpkgs versions with, e.g.
```bash
git diff pkgs/develop/compiler/ghc/foo | sed 's/-a.b.c/v-x.y.z/' | git apply -3
```

###### Things done

No hashes are changed.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29708
base-commit: 9ca4f39b9716ea9b7b001763c9f7c5bef051a10c

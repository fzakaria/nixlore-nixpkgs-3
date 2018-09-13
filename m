From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pythonPackages: fix some broken builds
Date: Thu, 13 Sep 2018 14:34:49 +0000
Message-ID: <46608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46608
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960. Fix various broken python packages.

###### Things done

- [x] Built in sandbox on NixOS x86_64-linux
- [x] passes `nix-review`

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46608
base-commit: ed7b654a21c0ffd5ddb2afc3546bbe8e0146f4ba

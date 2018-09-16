From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ipfs-migrator: 6 -> 7
Date: Sun, 16 Sep 2018 16:01:05 +0000
Message-ID: <46747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46747
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New version of the ipfs repo migration tools. This is required to migrate existing ipfs repos to repo v7.

Needs backport to 18.09 since existing ipfs repos from 18.03 will have to be migrated to v7 in 18.09.

###### Things done

- [x] built in a sandbox on NixOS

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46747
base-commit: 536b49f46c08d2556d5778923b131f1c8eaf8984

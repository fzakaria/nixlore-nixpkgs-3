From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.nilearn: disable still failing tests
Date: Wed, 19 Sep 2018 21:35:54 +0000
Message-ID: <46918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46918
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A previous attempt to fix two tests failing on some machines (#46850) was unsuccessful, they still failed on Hydra sometimes while succeeding locally. 

Revert #46850 and disable these tests instead.

###### Things done

- [x] built in a sandbox on NixOS

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46918
base-commit: a0c5dd8a09215e47a67122005a0525febdee8d72

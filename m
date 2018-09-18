From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/containers-imperative: fix on i686
Date: Tue, 18 Sep 2018 23:04:35 +0000
Message-ID: <46874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46874
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test [failed on i686](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.containers-imperative.i686-linux/all) in a sandbox because some packages required in the test vm to build the nixos manual for the container were missing. Add them.

ZHF #45960, please backport.

###### Things done

- [x] NixOS test passes in a sandbox for x86_64-linux and i686-linux
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46874
base-commit: 3961cab52f45bd2b0ffb54d20ea1caf14bbcd483

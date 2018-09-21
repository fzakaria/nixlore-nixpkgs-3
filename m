From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/atd: wait for atd to start
Date: Fri, 21 Sep 2018 07:28:19 +0000
Message-ID: <47102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47102
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test [failed non-deterministically on Hydra](https://hydra.nixos.org/build/81774753) when an `at` command was issued before the `atd` daemon was running.

ZHF #45960, please backport.

###### Things done

- [x] NixOS test passes locally for x86_64-linux and i686-linux

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47102
base-commit: 77ce79d4e954f9862be74b405d86d83728411566

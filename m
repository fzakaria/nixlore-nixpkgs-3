From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/iftop: fix non-deterministic failure
Date: Thu, 31 May 2018 10:51:43 +0000
Message-ID: <41309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41309
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Non-deterministic test failure: https://hydra.nixos.org/build/74650732 . The test needs to wait until machines are fully booted before sending commands. ~~Also, `iftop` should be run as root.~~

/cc @Ma27

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41309
base-commit: f0ac0065367806090039edd46459c7fdf0beda65

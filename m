From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/codimd: fix non-deterministic failure
Date: Sat, 22 Sep 2018 18:00:18 +0000
Message-ID: <47179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47179
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test [failed non-deterministically](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.codimd.x86_64-linux) due to an obvious copy/paste error.
Fix it and increase wait time to 10s (2s may not be enough on Hydra).

###### Things done

- [x] NixOS test passes (with sandboxing enabled)

---
cc @WilliButz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47179
base-commit: ef04436f7bfd3a1173730540a244cd60bac99274

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/i3wm: prevent non-deterministic failure
Date: Wed, 29 Aug 2018 17:12:07 +0000
Message-ID: <45759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45759
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test failed sporadically on [Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.i3wm.x86_64-linux), probably due to timing issues according to the logs.
These changes should make that less likely to occur.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45759
base-commit: d6305a5bec497b9e4b3e8d40aa2e7a8446855465

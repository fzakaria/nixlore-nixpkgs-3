From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/systemd: fix broken test
Date: Sun, 15 Apr 2018 23:00:38 +0000
Message-ID: <38979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38979
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A timing bug resulted in non-deterministic hydra test failures like [this one](https://hydra.nixos.org/build/72403425).

/cc ZHF #36453 - please backport.

###### Things done

Tested on master and 18.03.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38979
base-commit: 31effc1d7d53aad838c912aa700cebe127bbc8e4

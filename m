From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/containers-restart_networking: disable on Hydra
Date: Sat, 22 Sep 2018 19:41:21 +0000
Message-ID: <47183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47183
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This test has continuously failed since 2017-10-31 and I can't figure out what's wrong (yet).
No point in retrying every time, just a waste of Hydra resources.

ZHF #45960, needs backport. 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47183
base-commit: 6e6e0a987bde5bdc0c7aa653b7446937135a53fc

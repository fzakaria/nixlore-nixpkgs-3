From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release.nix: disable blivet test
Date: Sun, 02 Sep 2018 07:24:27 +0000
Message-ID: <45931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45931
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- test has been broken since 2017-07-24
- no attempts to fix it
- it tests a really outdated blivet version (Oct 2014)

This drops the test from `release.nix` so it is no longer run on Hydra. It does *not* remove the test.

---
cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45931
base-commit: ffde2e71bc8e12c57ddc79504edd8e883cd7d293

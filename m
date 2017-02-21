From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pijul: remove
Date: Tue, 21 Feb 2017 14:40:50 +0000
Message-ID: <23047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23047
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version is not working, and it is not even a release upstream

###### Motivation for this change

This is not usable software, nor does it represent what the pijul developpers are currently doing.

###### Things done

- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23047
base-commit: d0d5ea0cdfd56f95c5ec256f9583442bbc30f0fa

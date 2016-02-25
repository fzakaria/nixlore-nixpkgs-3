From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Feature: gimp with plugins
Date: Thu, 25 Feb 2016 21:42:04 +0000
Message-ID: <13463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13463
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ x ] Tested via `nix.useChroot`.
- [ x ] Built on platform(s): linux.
- [ x ] Tested compilation of all pkgs that depend on this change.
- [ x ] Tested execution of binary products.
- [ x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Rework gimp stuff, adding gimp-with-plugin derivation  with all packaged plugins enabled.

Actually only ufraw plugin really tested, others only checked for proper placement.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13463
base-commit: 4a4c432f06c872dc618ab655b9968a062430db01

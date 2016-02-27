From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] retrofe: init at 0.6.169
Date: Sat, 27 Feb 2016 14:52:11 +0000
Message-ID: <13503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13503
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): linux x86_64
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This adds [retrofe](http://www.retrofe.com/) a frontend for emulators similar to emulationstation. Retrofe is intended to be run from its install/download directory. That's why I have added `bin/retrofe-init` which creates a complete directory/configuration structure within the current directory + a `$PWD` wrapper (documented in the nix expression).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13503
base-commit: 9d092e324cbf972e6f76368156e054e9ccc2b68c

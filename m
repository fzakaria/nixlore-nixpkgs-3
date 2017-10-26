From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: all-cabal-hashes on release-17.09 is four months out of date
Date: Thu, 26 Oct 2017 16:24:43 +0000
Message-ID: <30832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30832
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [`all-cabal-hashes`](https://github.com/NixOS/nixpkgs-channels/blob/91375ce951db616711a7f23e9d1724dedf793cda/pkgs/data/misc/hackage/default.nix) package on 17.09 is four months out of date. The [corresponding package on `master`](https://github.com/NixOS/nixpkgs/blob/e6a3089ec4c7599a8fddd235d550bb30ef9ad261/pkgs/data/misc/hackage/default.nix) is only 12 days old. Can it be cherry-picked to `release-17.09` please :smiley:?

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30832

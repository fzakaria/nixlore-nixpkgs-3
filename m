From: "LemmingAvalanche" <LemmingAvalanche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The man page for git-series does not seem to work
Date: Sun, 04 Jun 2017 13:42:41 +0000
Message-ID: <26373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26373
X-GitHub-Login: LemmingAvalanche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description

The man page for [git-series](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/tools/git-series) does not seem to work.

Cc: maintainer @vmandela.

### Steps to reproduce

``` shell
$ nix-shell --pure -p git-series -p man -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz
[nix-shell:...]$ man git-series
No manual entry for git-series
[nix-shell:...]$ man git series
No manual entry for git
No manual entry for series
```

### Technical details

* System: Ubuntu 14.04.5 LTS
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107911.4f6ab299a0"
* Sandboxing enabled: N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26373

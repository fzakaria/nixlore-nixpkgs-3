From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should "emacsWrapper" also wrap PATH and PYTHONPATH?
Date: Mon, 23 Oct 2017 03:08:01 +0000
Message-ID: <30705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30705
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently `emacsWrapper` wraps the ` $EMACSLOADPATH` environment variable. I also think it would be useful to wrap other environment variables such as `$PATH` and  `$PYTHONPATH`.

This would make it a whole lot easier and intuitive to work with certain modes like `flycheck` which checks `$PATH` for checkers and linters and `jedi-mode` which requires some python dependencies both in `$PATH` and `$PYTHONPATH`.

I want to be able to add non-elisp packages to `emacsWithPackages` and have things just work.

## Technical details

* System:
18.03.git.fd3bb25895M (Impala)
* Nix version:
nix-env (Nix) 1.11.15
* Nixpkgs version:
"18.03.git.fd3bb25895M"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30705

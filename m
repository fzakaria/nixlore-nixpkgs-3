From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current ghc (8.0.2) has lots of missing packages.
Date: Mon, 06 Nov 2017 09:07:44 +0000
Message-ID: <31306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31306
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Please see the [err.log](https://github.com/NixOS/nixpkgs/files/1445565/err.log) captured by following command:

    $ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p ghc --run 'ghc-pkg check' 2>err.log

In contrast `ghc784`, `ghc7103`, `ghc821` and `ghcHEAD` doesn't to have any problem

    $ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p haskell.compiler.ghc821 --run 'ghc-pkg check'

## Related issues

https://github.com/NixOS/nixpkgs/issues/30949

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31306

From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix install failure
Date: Mon, 02 Jul 2012 01:43:30 +0000
Message-ID: <30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mac OS X Lion 10.7.4
nix 1.0 binary install
nixpkgs: 823f7d012b42e3c2cd341eab9e8f9ae09da52f02
```
$ nix-env -i cabal2nix
error: assertion failed at `/Users/<user>/code/nixpkgs/pkgs/development/compilers/ghc/6.10.1-binary.nix:7:1'
(use `--show-trace' to show detailed location information)
```
Adding "x86_64-darwin" to the list of supportedPlatforms in ../compilers/ghc/6.10.1-binary.nix allows cabal2nix to install.

How could ghc 6.10.1 binary be causing a problem with cabal2nix? I am currently using ghc-7.4.1-wrapper.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30

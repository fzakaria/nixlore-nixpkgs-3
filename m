From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update language-puppet to 1.1.1 from hackage
Date: Mon, 20 Apr 2015 19:29:45 +0000
Message-ID: <7490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7490
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix `language-puppet` (which depends on hruby). I have managed to build it in a `nix-shell` with [this default.nix file](https://github.com/bartavelle/language-puppet/blob/master/default.nix) using the default ghc-7.10.x.

As a note the `puppetresources` package can be completely deleted (I know it is disabled anyway); it is deprecated and superseded by this package.

A little question : is there a tool that actually updates this automatically from hackage ?

Could you activate `language-puppet` in `cabal2nix` ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7490
base-commit: 413d124e6833e53cc741278b4164b7b6297b806a

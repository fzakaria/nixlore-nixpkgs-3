From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why purescript belong haskellPackage instead of to nodePackages?
Date: Thu, 07 Sep 2017 12:51:17 +0000
Message-ID: <29078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29078
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `purescript` official [guide](http://www.purescript.org/) recommend purescript and tools installation via `npm` but current nix's purescript seem to come from `hackage` or `haskell`.

What is the ecosystem of purescript in nix's point-of-view?
How purescript's packages is managed?

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p purescript --run 'purs --version'
    0.11.6

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p haskellPackages.purescript --run 'purs --version'
    0.11.6

---

Also, I ask a similar question to this on [stackoverflow](https://stackoverflow.com/questions/46094241/need-help-on-start-using-purescript-on-nixos).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29078

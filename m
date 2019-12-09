From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update `haskellPackages.stack2cabal` from 1.0.3 to 1.0.5
Date: Mon, 09 Dec 2019 21:50:01 +0000
Message-ID: <75397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75397
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, installing `pkgs.haskellPackages.stack2cabal` from `<unstable>` installs `stack2cabal 1.0.3`. This fails since it is marked as broken due to a broken downstream dependency in `stackage2hackage`. The maintainer of `stack2cabal` has updated the constraints such that it should no longer result in a broken build. Nix should update to version `1.0.5` and remove the `broken` flag.

I have never updated a Haskell package version. How is this done?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75397

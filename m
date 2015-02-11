From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal-install doesn't find ghc
Date: Wed, 11 Feb 2015 10:20:37 +0000
Message-ID: <6299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6299
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to run `cabal init` I get the error `cabal: The program 'ghc' version >=6.4 is required but it could not be found.`. I am using haskellngPackages.cabal-install (just did a git pull but it doesn't seem to have changed). It used to work fine the last time I tried it (a few days ago). I tried going back a few generations where I am pretty sure that it worked but it keeps complaining. I am using cabal with nix-env instead of inside a shell environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6299

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to `unbreak` haskellPackages.ip ?
Date: Sat, 25 May 2019 13:41:43 +0000
Message-ID: <62043.c495919396@nixpkgs.nixlore.dev>
In-Reply-To: <62043@nixpkgs.nixlore.dev>
References: <62043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62043#issuecomment-495919396
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, those alternate version packages come from the `extra-packages` field here: https://github.com/NixOS/nixpkgs/blob/4dd5c93998da55002fdec1c715c680531420381c/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2355. Because `ip_1_5_0` isn't there though, it might be a dependency of one of those, unsure about that.

Ping @peti, I am sometimes also quite lost regarding the Haskell package stuff.

In any case if you want to unbreak/fix Haskell packages, this should go to the `haskell-updates` branch.

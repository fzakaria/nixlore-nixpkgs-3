From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chez and Haskell packages have no derivations
Date: Sat, 10 Aug 2019 16:19:01 +0000
Message-ID: <66383.c520161470@nixpkgs.nixlore.dev>
In-Reply-To: <66383@nixpkgs.nixlore.dev>
References: <66383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66383#issuecomment-520161470
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try ` nix-env -iA nixos.chez` instead of `nix-env -i chez`. In general `nix-env -i` can be a bit funny. (It uses package name instead of attribute name)
Similarly for hoogle `nix-env -iA nixos.haskellPackages.hoogle` should do the trick

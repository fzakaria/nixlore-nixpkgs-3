From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.idris standard libraries are missing from the derivation
Date: Thu, 09 Apr 2015 04:45:41 +0000
Message-ID: <7014.c91114302@nixpkgs.nixlore.dev>
In-Reply-To: <7014@nixpkgs.nixlore.dev>
References: <7014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7014#issuecomment-91114302
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their [https://github.com/idris-lang/Idris-dev/blob/master/Setup.hs](Setup.hs) seems to have generalized code intended to handle both `cabal install` and `cabal copy`.

Attempting to ping @david-christiansen (random contributor to Idris's Setup.hs, but GitHub isn't auto-completing it) --- nix-specific stuff aside, does this problem of libraries not being copied over look familiar?

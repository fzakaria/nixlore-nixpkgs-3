From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make buildLocalCabal available in haskell-ng
Date: Wed, 22 Apr 2015 15:20:45 +0000
Message-ID: <7512.c95233344@nixpkgs.nixlore.dev>
In-Reply-To: <7512@nixpkgs.nixlore.dev>
References: <7512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7512#issuecomment-95233344
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, I use cabal2nix --shell and that works really well for development. However, having to modify a generated file to build (and deploy) your project doesn't sound right.

IMHO, editing out the `.env` bit at the end of the generated file is not a particularly big problem. Arguably, it would be nice if `cabal2nix` would have a third mode to generate that kind of output directly. I just never bothered to make the necessary changes.

> Also I notice that you didn't mention cabal2nix without --shell, does that mean it's not intended to 
> work with the new Haskell infrastructure?

`cabal2nix` works fine with the new infrastructure.

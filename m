From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Switch the default Haskell package set to GHC 7.10.1.
Date: Fri, 17 Apr 2015 23:54:58 +0000
Message-ID: <7037.c94101198@nixpkgs.nixlore.dev>
In-Reply-To: <7037@nixpkgs.nixlore.dev>
References: <7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7037#issuecomment-94101198
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've checked `mtl` version in `configuration-ghc-7.8.x.nix` but haven't thought to check if `transformers-compat` actually lists it as a dependency! Thanks for the fix.

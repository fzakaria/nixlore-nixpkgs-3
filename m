From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install doesn't find ghc
Date: Wed, 11 Feb 2015 10:49:28 +0000
Message-ID: <6299.c73862960@nixpkgs.nixlore.dev>
In-Reply-To: <6299@nixpkgs.nixlore.dev>
References: <6299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6299#issuecomment-73862960
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah `nix-shell -p haskellngPackages.ghc` work, but shouldn't cabal install also work outside of nix-shell?

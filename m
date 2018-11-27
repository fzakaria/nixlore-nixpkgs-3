From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build ghc7103Binary on musl
Date: Tue, 27 Nov 2018 09:44:28 +0000
Message-ID: <47095.c441993567@nixpkgs.nixlore.dev>
In-Reply-To: <47095@nixpkgs.nixlore.dev>
References: <47095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47095#issuecomment-441993567
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc7103Binary no longer exists in nixpkgs and `nix build 'nixpkgs.pkgsMusl.haskell.packages.ghc821Binary.ghc'` seems to produce a functioning GHC, so I'm going to close this.

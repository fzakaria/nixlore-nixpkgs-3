From: "ruedigerha" <ruedigerha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Sat, 16 Aug 2014 18:15:56 +0000
Message-ID: <2689.c52401595@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-52401595
X-GitHub-Login: ruedigerha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the [binary distribution from haskell.org](http://www.haskell.org/ghc/download_ghc_7_8_3#macosx_x86_64). I did a `configure`/`make` as in the `INSTALL` instructions, but I'm not sure if that is necessary. It won't build everything from source, so it's a lot faster than asking Nix to build from source. Then I copied that Haddock binary into the Nix store.

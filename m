From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghcjs.cabal-install fails to build
Date: Tue, 31 Jan 2017 23:09:36 +0000
Message-ID: <20173.c276523398@nixpkgs.nixlore.dev>
In-Reply-To: <20173@nixpkgs.nixlore.dev>
References: <20173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20173#issuecomment-276523398
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto The native `cabal-install` should work, IIRC, if you configure your build to use the ghcjs compiler; I don't think cabal-install has ever built on ghcjs.

Does that help at all?

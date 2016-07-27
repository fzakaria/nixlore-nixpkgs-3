From: "RyanGlScott" <RyanGlScott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Wed, 27 Jul 2016 00:38:12 +0000
Message-ID: <15916.c235448397@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-235448397
X-GitHub-Login: RyanGlScott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also released [`generic-deriving-1.10.7`](http://hackage.haskell.org/package/generic-deriving-1.10.7) to Hackage, which replaces the apostrophes in the offending modules with underscores to avoid this issue. I compiled it successfully with `--enable-split-objs`, so it seems to work.

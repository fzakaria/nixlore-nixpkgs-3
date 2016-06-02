From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Thu, 02 Jun 2016 04:43:07 +0000
Message-ID: <15916.c223194077@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-223194077
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is similar to https://github.com/NixOS/nixpkgs/issues/10148 in that it involves GHCJS having a problem with a haddock-related dependency, though in this case that dependency is `haddock-api` not `haddock-html`.

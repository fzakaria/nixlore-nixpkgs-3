From: "mstarzyk" <mstarzyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-idris: update to version 0.9.15
Date: Mon, 27 Oct 2014 22:55:36 +0000
Message-ID: <4690.c60684274@nixpkgs.nixlore.dev>
In-Reply-To: <4690@nixpkgs.nixlore.dev>
References: <4690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4690#issuecomment-60684274
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not use cabal2nix, just edited pkgs/development/compilers/idris/default.nix, and removed overrided optparse-applicative, as idris requires 0.11.
I did a branch out of the nixpkgs revision 50be0d5 matching the nixpkgs-unstable channel, so that the build does not take forever (as it seems it does in travis).

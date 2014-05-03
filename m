From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-haddock-ghc7.6.3-2.14.2 fails to install
Date: Sat, 03 May 2014 09:55:18 +0000
Message-ID: <2257.c42101032@nixpkgs.nixlore.dev>
In-Reply-To: <2257@nixpkgs.nixlore.dev>
References: <2257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2257#issuecomment-42101032
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually due to lack of attention by upstream (me) and 2.14.2 (and 2.14.1) went out with looser GHC version bounds than they should have. This will be fixed with 2.14.3 release which is scheduled for when GHC 7.8.3 comes out.

You could probably fix it on nix side by specifying GHC 7.8 directly.

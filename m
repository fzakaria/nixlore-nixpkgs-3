From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable static libraries in "gmp" to allow static linking of Haskell programs.
Date: Wed, 21 Jan 2015 15:53:30 +0000
Message-ID: <5855.c70862071@nixpkgs.nixlore.dev>
In-Reply-To: <5855@nixpkgs.nixlore.dev>
References: <5855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5855#issuecomment-70862071
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If, after we merge this PR, someone wanted to statically compile a haskell program, they only would need to add a like to their nix config and rebuild ghc (that's 3 hours on hydra) and the haskell packages they use (which they would need to do outside of nix). It's not that bad.

I guess that, as long as we put a paragraph about how to do that on the wiki, there shouldn't be any problems.

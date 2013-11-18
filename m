From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Use propagatedUserEnvPkgs?
Date: Mon, 18 Nov 2013 11:52:00 +0000
Message-ID: <1230.c28692330@nixpkgs.nixlore.dev>
In-Reply-To: <1230@nixpkgs.nixlore.dev>
References: <1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1230#issuecomment-28692330
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `ghc-wrapper` can install libraries but leave them useless, then what is the value of it? Fwiw, I hit exactly the same problem of @bennofs - and I would argue that `nix-env -iA haskellPackages.xmonadContrib` should let me then do `import XMonad.whatever`. I shouldn't need to take more steps.

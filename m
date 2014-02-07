From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add several haskell packages
Date: Fri, 07 Feb 2014 12:23:24 +0000
Message-ID: <1694.c34432336@nixpkgs.nixlore.dev>
In-Reply-To: <1694@nixpkgs.nixlore.dev>
References: <1694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1694#issuecomment-34432336
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti oops, yes, I missed that, sorry. done.

There're two versions because
- `ixdopp` needs 0.1.3 and patching it to use 1.0.1 is nontrivial,
- I use 1.0.1 for my stuff,
- 1.0.1 is current and people that want it will want it.

As for why we need `ixdopp` at all there's `haskellPackages.indexed` package in nixpkgs, `ixdopp` is a preprocessor for `do` syntax for indexed monads which makes `indexed` package much more useful.

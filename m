From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: handling of cabal flags for dependencies
Date: Fri, 24 Apr 2020 09:22:41 +0000
Message-ID: <85777.c618903708@nixpkgs.nixlore.dev>
In-Reply-To: <85777@nixpkgs.nixlore.dev>
References: <85777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85777#issuecomment-618903708
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a well-known problem with https://github.com/NixOS/cabal2nix.  If this were to be fixed in cabal2nix, then it would also be fixed here in nixpkgs.  Please take a look on the issue tracker for cabal2nix for people talking about this.

Also, I don't know if you're aware of it, but https://github.com/input-output-hk/haskell.nix is usually able to generate builds that respect cabal flags more faithfully.

From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquid haskell can't find module
Date: Fri, 22 May 2015 17:37:21 +0000
Message-ID: <7945.c104722841@nixpkgs.nixlore.dev>
In-Reply-To: <7945@nixpkgs.nixlore.dev>
References: <7945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7945#issuecomment-104722841
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe I only have a `manifest.nix` file in `$HOME/.nix-profile`, but based on your suggestion I came up with this command instead:

`(eval "$(grep "export NIX_GHC_LIBDIR" $(which ghc))" && liquid test.hs)`

... which seems to work for me.

Thanks!

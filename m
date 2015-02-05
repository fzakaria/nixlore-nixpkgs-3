From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: nix-build using old cabal version
Date: Thu, 05 Feb 2015 20:20:48 +0000
Message-ID: <6181.c73119112@nixpkgs.nixlore.dev>
In-Reply-To: <6181@nixpkgs.nixlore.dev>
References: <6181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6181#issuecomment-73119112
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean. Builds in `haskellngPackages` always use the native version of `Cabal` that comes with the compiler -- and that would be 1.18.x in case of GHC 7.8.x. Cabal 1.22.x isn't used.

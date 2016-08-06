From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod does not build with ghc-8.0.1 in NixOS unstable
Date: Sat, 06 Aug 2016 15:54:05 +0000
Message-ID: <17534.c238030146@nixpkgs.nixlore.dev>
In-Reply-To: <17534@nixpkgs.nixlore.dev>
References: <17534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17534#issuecomment-238030146
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this, builds fine on master. 

@romildo I think that way is fine, although I would have `haskell = (import /path/to/nixpkgs {}).haskell` instead as this picks up any extra callPackage arguments that might be passed in `all-packages.nix` for `haskell`.

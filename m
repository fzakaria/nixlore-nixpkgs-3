From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Sun, 24 Dec 2017 17:30:41 +0000
Message-ID: <32629.c353795564@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#issuecomment-353795564
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar:

> $ nix-build -A haskell.packages.ghc802.mtl
> [snip]
> /nix/store/0bvk0df880x9s5sfacb3z97f40lysmff-stdenv/setup: eval: line 1101: unexpected EOF while looking for matching `''
> builder for '/nix/store/25mlqxgzcag7kscqmmbzsqj7w53asb45-mtl-2.2.1.drv' failed with exit code 2
> error: build of '/nix/store/25mlqxgzcag7kscqmmbzsqj7w53asb45-mtl-2.2.1.drv' failed
>

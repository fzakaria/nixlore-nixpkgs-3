From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Fri, 12 Apr 2019 07:10:20 +0000
Message-ID: <59297.c482464193@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482464193
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strange thing is that I can't reproduce this problem without nix so perhaps it's the interaction of this flag with another flag which causes the issue. I am trying various incantations of `cabal install` with options such as `--enable-library-for-ghci` and the library build products look the same as the nix build products but the libraries are still fast to load into ghci.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Tue, 21 May 2019 11:02:31 +0000
Message-ID: <59919.c494344436@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#issuecomment-494344436
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the flags are wrong, looking at lua5.2 pkgconfig, it advises to link with -llua, not -llua5.2:
`Libs: -L/nix/store/l00fyl6fqhgbw2rg3nkw0qwd3jh32ibp-lua-5.2.4/lib -llua -lm
Maybe the maintainer could bump the package to today's version as there seems to be activity but no release on the github https://github.com/UltraStar-Deluxe/USDX
`

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce DWARF-enabled Haskell package set
Date: Sat, 15 Dec 2018 19:44:58 +0000
Message-ID: <51987.c447593134@nixpkgs.nixlore.dev>
In-Reply-To: <51987@nixpkgs.nixlore.dev>
References: <51987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51987#issuecomment-447593134
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you looked at separate-debug-info.sh?

Will that work easily for GHC?

I noticed that on https://ghc.haskell.org/trac/ghc/wiki/DWARF#OpenIssues it says:

> Tibell suggested, the best approach might be to look at options to implement `-gsplit-dwarf`, which would allow us to ship a DWARF package separately.

which sounds to me like it won't work straight away.

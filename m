From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Fri, 12 Apr 2019 06:00:45 +0000
Message-ID: <59297.c482448489@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482448489
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this issue is what caused https://gitlab.haskell.org/ghc/ghc/issues/15524

I also managed to build GHC with this flag patched away. Thank you @michaelpj and @cdepillabout for finding this issue and pointing me to it.

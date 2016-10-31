From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cabal: enable multi-threaded builds with GHC 7.8.x or later"
Date: Mon, 31 Oct 2016 12:15:11 +0000
Message-ID: <4554.c257278922@nixpkgs.nixlore.dev>
In-Reply-To: <4554@nixpkgs.nixlore.dev>
References: <4554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4554#issuecomment-257278922
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti there was a talk at Haskell Implementors Workshop about all of the work put into [GHC #4012](https://ghc.haskell.org/trac/ghc/ticket/4012). Supposedly most of the problems have been solved as of 8.0.2 - especially since the removal of `Ord Unique`.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Sat, 25 Oct 2014 21:38:10 +0000
Message-ID: <4666.c60498352@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60498352
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether I have enough context to understand this issue. In what way does `cabal install` not work, exactly? As far as I know, there are some use cases where it doesn't work (i.e. it doesn't interact well with ghc-wrapper) and some where it does work (i.e. in combination with `ghcWithPackages` and sandboxes). So I'm not sure what particular use-case you are referring to?

Anyway, I totally agree that we need Haskell documentation in the manual. This subject is sadly under-documented. I'll write a chapter about it in time for the 14.11 release branch.

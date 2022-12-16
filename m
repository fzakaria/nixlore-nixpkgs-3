From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Fri, 16 Dec 2022 03:59:06 +0000
Message-ID: <32586.c1354164504@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-1354164504
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What do you mean by the "compiler offering" a version of a package?
> 
> `ghc` comes with a set of libraries, like `containers-0.6.2.1` in `ghc-8.10.3`, for example. Linking non-trivial applications with a different version of `containers` than the one provided by `ghc` is problematic and should best be avoided if possible.

I think @cdepillabout's gist here does exactly that? 

https://gist.github.com/cdepillabout/a1b7226063f7aa57878059f9a3c638b4

Though something may have changed to make this possible since your last comment.

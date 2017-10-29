From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:07:24 +0000
Message-ID: <30906.rc147572332@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572332
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
> @@ -249,7 +249,7 @@ of the wrapper script then executes the real `ghc`, but passes the path to the
>  new `lib` directory using GHC's `-B` flag.
>  
>  The purpose of those environment variables is to work around an impurity in the
> -popular [ghc-paths](http://hackage.haskell.org/package/ghc-paths) library. That
> +popular [ghc-paths](https://hackage.haskell.org/package/ghc-paths) library. That

👍

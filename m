From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:08:30 +0000
Message-ID: <30906.rc147572353@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572353
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
> @@ -890,7 +890,7 @@ failures. Additionally the source of your package is gotten from first invoking
>  #### checkUnusedPackages
>  
>  Applying `haskell.lib.checkUnusedPackages` to a Haskell package invokes
> -the [packunused](http://hackage.haskell.org/package/packunused) tool on the
> +the [packunused](https://hackage.haskell.org/package/packunused) tool on the

this file looks good

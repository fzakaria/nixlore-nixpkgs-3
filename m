From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:07:55 +0000
Message-ID: <30906.rc147572339@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572339
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
> @@ -345,13 +345,13 @@ workarounds.
> [...]
> +[Stack](https://haskellstack.org) is a popular build tool for Haskell projects.
>  It has first-class support for Nix. Stack can optionally use Nix to
>  automatically select the right version of GHC and other build tools to build,
>  test and execute apps in an existing project downloaded from somewhere on the
>  Internet. Pass the `--nix` flag to any `stack` command to do so, e.g.
>  ```shell
> -git clone --recursive http://github.com/yesodweb/wai
> +git clone --recursive https://github.com/yesodweb/wai

👍

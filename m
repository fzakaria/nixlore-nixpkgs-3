From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Mon, 06 Mar 2017 10:23:29 +0000
Message-ID: <23535.rc104382303@nixpkgs.nixlore.dev>
In-Reply-To: <23535.rc104318248@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.rc104318248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104382303
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -775,32 +813,32 @@ This is because files are included that depend on items in the Nix store which h
> [...]
>  
>  If you get the following error:
> -
> -    could not create '/nix/store/6l1bvljpy8gazlsw2aw9skwwp4pmvyxw-python-2.7.8/etc':
> -    Permission denied
> -
> -This is a [known bug](https://github.com/pypa/setuptools/issues/130) in setuptools.
> +```

I didn't find any mention of required blank lines before and after "fenced" code blocks, and both GitHub and https://stackedit.io/editor are rendering fine without.

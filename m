From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 17:23:01 +0000
Message-ID: <23535.rc104318248@nixpkgs.nixlore.dev>
In-Reply-To: <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104318248
X-GitHub-Login: matthiasbeyer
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

I'm not entirely sure, but it could be that we need blank lines before and after code listings that are introduced with three back-ticks... ?

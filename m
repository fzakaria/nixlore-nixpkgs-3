From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts{,-extra,-cjk}: update
Date: Mon, 24 Feb 2020 16:21:09 +0000
Message-ID: <79762.rc383366658@nixpkgs.nixlore.dev>
In-Reply-To: <79762.patch.cf792da8357d@nixpkgs.nixlore.dev>
References: <79762@nixpkgs.nixlore.dev> <79762.patch.cf792da8357d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79762#discussion_r383366658
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -1,28 +1,45 @@
> -{ stdenv, fetchzip, fetchFromGitHub, optipng, cairo, python3Packages, pkgconfig, pngquant, which, imagemagick }:
> +{ stdenv
> +, stdenvNoCC
> +, lib
> +, fetchFromGitHub
> +, fetchurl

Unused attribute.

```suggestion
```

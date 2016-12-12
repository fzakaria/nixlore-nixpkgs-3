From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Mon, 12 Dec 2016 19:56:08 +0000
Message-ID: <21093.rc92026717@nixpkgs.nixlore.dev>
In-Reply-To: <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev> <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#discussion_r92026717
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
> @@ -12,34 +13,54 @@ let
> [...]
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXi
> +    xorg.libXrandr
> +    xorg.libXrender
> +    xorg.libXtst
>      zlib
> +    qt55.qtbase

Along the same lines as above, use `qtbase` and `qtdeclarative` here.

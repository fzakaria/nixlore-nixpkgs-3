From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: http -> https
Date: Wed, 27 Jun 2018 19:04:46 +0000
Message-ID: <42665.rc198607928@nixpkgs.nixlore.dev>
In-Reply-To: <42665.patch.92918b084b44@nixpkgs.nixlore.dev>
References: <42665@nixpkgs.nixlore.dev> <42665.patch.92918b084b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42665#discussion_r198607928
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17523,7 +17523,7 @@ EOF
>      doCheck = false;
>      meta = {
>        description = "A client side encrypted pastebin";
> -      homepage = "http://0bin.net/";
> +      homepage = https://0bin.nbet/;

`s/nbet/net/`

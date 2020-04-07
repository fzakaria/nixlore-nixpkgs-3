From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beluga: 20180403 -> unstable-2020-03-11
Date: Tue, 07 Apr 2020 02:45:31 +0000
Message-ID: <84535.rc404504079@nixpkgs.nixlore.dev>
In-Reply-To: <84535.r388747825@nixpkgs.nixlore.dev>
References: <84535@nixpkgs.nixlore.dev> <84535.r388747825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84535#discussion_r404504079
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sedlex/default.nix b/pkgs/development/ocaml-modules/sedlex/default.nix
> @@ -1,33 +1,32 @@
> [...]
> -
> -  createFindlibDestdir = true;
> -
> -  dontStrip = true;
> +  doCheck = true;
>  
>    meta = {
>      homepage = https://github.com/ocaml-community/sedlex;

You need to add `"` to the homepage. Please :)

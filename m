From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Wed, 29 Aug 2018 21:54:36 +0000
Message-ID: <45682.rc213847284@nixpkgs.nixlore.dev>
In-Reply-To: <45682.rc213837990@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.rc213837990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213847284
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,22 +1,33 @@
> [...]
> +
> +with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "opencolorio-${version}";
>    version = "1.1.0";
>  
>    src = fetchurl {

Done. Thanks.

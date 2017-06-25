From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: 5-0-361-0 -> 5-0-369-0
Date: Sun, 25 Jun 2017 10:59:54 +0000
Message-ID: <26836.rc123895961@nixpkgs.nixlore.dev>
In-Reply-To: <26836.patch.f5665e9ab4dc@nixpkgs.nixlore.dev>
References: <26836@nixpkgs.nixlore.dev> <26836.patch.f5665e9ab4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26836#discussion_r123895961
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "5-0-369-0";
>  
>    preferLocalBuild = true;
>  
>    src = fetchurl {
>      url = "http://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2";
> -    sha256 = "14kidnk8bidklv474zqipv3f77qnfmc697pl407v0rja481c649a";
> +    sha256 = "0b5015z1ff3ksnkmyn2hbfwvhqp1572pdn8llpws32k7w1lb0jnk";

Can you ask them to not delete old releases. Otherwise I would suggest to mirror the source somewhere else (archive.org).

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: 5-0-361-0 -> 5-0-369-0
Date: Sun, 25 Jun 2017 11:22:40 +0000
Message-ID: <26836.rc123896470@nixpkgs.nixlore.dev>
In-Reply-To: <26836.rc123895961@nixpkgs.nixlore.dev>
References: <26836@nixpkgs.nixlore.dev> <26836.rc123895961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26836#discussion_r123896470
X-GitHub-Login: Ma27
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

yes, I'll notify their support. However I'm unsure about a redistribution (using a service such as `archive.org`) as `meta.licenses` lists a `geogebra` license.

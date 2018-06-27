From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: http -> https sources
Date: Wed, 27 Jun 2018 21:47:51 +0000
Message-ID: <42676.rc198651927@nixpkgs.nixlore.dev>
In-Reply-To: <42676.patch.df5bbcb93405@nixpkgs.nixlore.dev>
References: <42676@nixpkgs.nixlore.dev> <42676.patch.df5bbcb93405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42676#discussion_r198651927
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/buildtorrent/default.nix b/pkgs/tools/misc/buildtorrent/default.nix
> @@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
>  	name = "buildtorrent-${version}";
>  
>  	src = fetchurl {
> -		url = "http://mathr.co.uk/blog/code/${name}.tar.gz";
> +		url = "http://mathr.https://mathr.co.uk/blog/code/z";.tar.gz

It somehow messed up here.. Not sure what happened

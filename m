From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.0.3 -> 2.0.4
Date: Sun, 05 Mar 2017 15:10:46 +0000
Message-ID: <22793.rc104314870@nixpkgs.nixlore.dev>
In-Reply-To: <22793.rc104310255@nixpkgs.nixlore.dev>
References: <22793@nixpkgs.nixlore.dev> <22793.rc104310255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22793#discussion_r104314870
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -1,8 +1,11 @@
> [...]
> +  gzip, bzip2, pkgconfig, flex, check,
> +  pam, coreutils
> +}:
>  
>  stdenv.mkDerivation rec {
>    name = "kbd-${version}";
> -  version = "2.0.3";
> +  version = "2.0.4";

Oops

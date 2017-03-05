From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.0.3 -> 2.0.4
Date: Sun, 05 Mar 2017 11:22:36 +0000
Message-ID: <22793.rc104310255@nixpkgs.nixlore.dev>
In-Reply-To: <22793.patch.1c01ec6f98b0@nixpkgs.nixlore.dev>
References: <22793@nixpkgs.nixlore.dev> <22793.patch.1c01ec6f98b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22793#discussion_r104310255
X-GitHub-Login: matthiasbeyer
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

The hash didn't change with the package update? I doubt that! :smile:

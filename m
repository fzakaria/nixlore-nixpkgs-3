From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 08:04:09 +0000
Message-ID: <41365.rc193324874@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193324874
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +, pkgconfig
> +}:
>  
>  stdenv.mkDerivation rec {
> -  name = "fribidi-${version}";
> -  version = "0.19.7";
> +  name = "${pName}-${version}";
> +  pName = "fribidi";

ditto.

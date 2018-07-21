From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] write_stylus: add desktop icon
Date: Sat, 21 Jul 2018 16:09:56 +0000
Message-ID: <43864.rc204214527@nixpkgs.nixlore.dev>
In-Reply-To: <43864.rc204212758@nixpkgs.nixlore.dev>
References: <43864@nixpkgs.nixlore.dev> <43864.rc204212758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43864#discussion_r204214527
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -16,6 +17,12 @@ stdenv.mkDerivation rec {
>      url = "http://www.styluslabs.com/write/write${version}.tar.gz";
>      sha256 = "1p6glp4vdpwl8hmhypayc4cvs3j9jfmjfhhrgqm2xkgl5bfbv2qd";
>    };
> +
> +  icon = fetchurl {
> +    url = "https://oyra.eu/write/icon.tar.gz";

License: Free for commercial use

Downloaded from https://www.iconfinder.com/icons/50835/edit_pencil_write_icon

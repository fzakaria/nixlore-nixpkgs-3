From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] write_stylus: add desktop icon
Date: Sat, 21 Jul 2018 14:54:14 +0000
Message-ID: <43864.rc204212758@nixpkgs.nixlore.dev>
In-Reply-To: <43864.patch.d9feed264e25@nixpkgs.nixlore.dev>
References: <43864@nixpkgs.nixlore.dev> <43864.patch.d9feed264e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43864#discussion_r204212758
X-GitHub-Login: Mic92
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

What is the license of this file? Is it your own creation or what is the origin?

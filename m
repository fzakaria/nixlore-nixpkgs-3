From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] write_stylus: add desktop icon
Date: Tue, 23 Apr 2019 12:27:41 +0000
Message-ID: <43864.rc277650327@nixpkgs.nixlore.dev>
In-Reply-To: <43864.rc204212758@nixpkgs.nixlore.dev>
References: <43864@nixpkgs.nixlore.dev> <43864.rc204212758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43864#discussion_r277650327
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

True, it's on my todo list but i haven't found the time yet.

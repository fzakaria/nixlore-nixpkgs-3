From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricty: change mirror and homepage url
Date: Sun, 20 Oct 2019 13:55:05 +0000
Message-ID: <71437.rc336779886@nixpkgs.nixlore.dev>
In-Reply-To: <71437.patch.bc09bf4d712b@nixpkgs.nixlore.dev>
References: <71437@nixpkgs.nixlore.dev> <71437.patch.bc09bf4d712b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71437#discussion_r336779886
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ricty/default.nix b/pkgs/data/fonts/ricty/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "4.1.1";
>  
>    src = fetchurl {
> -      url = "https://www.rs.tus.ac.jp/yyusa/ricty/ricty_generator-${version}.sh";
> +      url = " http://www.yusa.lab.uec.ac.jp/~yusa/ricty/ricty_generator-${version}.sh";

please remove the whitespace between " and http

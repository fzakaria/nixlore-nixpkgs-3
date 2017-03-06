From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grc: 1.9 -> 1.10.1
Date: Mon, 06 Mar 2017 02:58:25 +0000
Message-ID: <23324.rc104337341@nixpkgs.nixlore.dev>
In-Reply-To: <23324.rc104310170@nixpkgs.nixlore.dev>
References: <23324@nixpkgs.nixlore.dev> <23324.rc104310170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23324#discussion_r104337341
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
> @@ -1,19 +1,30 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  version = "1.9";
>    name    = "grc-${version}";
> +  version = "1.10";
>  
> -  src = fetchurl {
> -    url    = "http://korpus.juls.savba.sk/~garabik/software/grc/grc_${version}.orig.tar.gz";

Upstream moved. I've added a note in the commit.

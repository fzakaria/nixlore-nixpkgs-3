From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inspectrum: 20160403 -> 20170218
Date: Thu, 16 Mar 2017 23:47:29 +0000
Message-ID: <23903.rc106557775@nixpkgs.nixlore.dev>
In-Reply-To: <23903.rc106499199@nixpkgs.nixlore.dev>
References: <23903@nixpkgs.nixlore.dev> <23903.rc106499199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23903#discussion_r106557775
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inspectrum/default.nix b/pkgs/applications/misc/inspectrum/default.nix
> @@ -1,18 +1,35 @@
> [...]
> +, gnuradio
> +, liquid-dsp
> +}:
>  
>  stdenv.mkDerivation rec {
>    name = "inspectrum-${version}";
> -  version = "20160403";
> +  version = "20170218";

Version 0.2 has some bugs, which are fixed in latest git. So the question is if it's preferred to have the version with the tag or the one containing the bugfix...

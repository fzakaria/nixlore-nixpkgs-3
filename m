From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inspectrum: 20160403 -> 20170218
Date: Thu, 16 Mar 2017 18:38:09 +0000
Message-ID: <23903.rc106499199@nixpkgs.nixlore.dev>
In-Reply-To: <23903.patch.2876cd7e98df@nixpkgs.nixlore.dev>
References: <23903@nixpkgs.nixlore.dev> <23903.patch.2876cd7e98df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23903#discussion_r106499199
X-GitHub-Login: Mic92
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

How about version 0.2, which was released on 3. February?

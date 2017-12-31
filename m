From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: Fix cross, again
Date: Sun, 31 Dec 2017 04:43:18 +0000
Message-ID: <33186.rc159133735@nixpkgs.nixlore.dev>
In-Reply-To: <33186.rc159109053@nixpkgs.nixlore.dev>
References: <33186@nixpkgs.nixlore.dev> <33186.rc159109053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33186#discussion_r159133735
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -53,6 +53,14 @@ stdenv.mkDerivation rec {
>      # elf32-littlearm-vxworks in favor of the first.
>      # https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345472766
>      ./disambiguate-arm-targets.patch
> +

I have reported this at https://sourceware.org/bugzilla/show_bug.cgi?id=22458, with no response so far. (Said so in https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345491222.)

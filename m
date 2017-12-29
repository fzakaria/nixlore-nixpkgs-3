From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: Fix cross, again
Date: Fri, 29 Dec 2017 22:42:17 +0000
Message-ID: <33186.rc159109053@nixpkgs.nixlore.dev>
In-Reply-To: <33186.patch.c15c44923661@nixpkgs.nixlore.dev>
References: <33186@nixpkgs.nixlore.dev> <33186.patch.c15c44923661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33186#discussion_r159109053
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -53,6 +53,14 @@ stdenv.mkDerivation rec {
>      # elf32-littlearm-vxworks in favor of the first.
>      # https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345472766
>      ./disambiguate-arm-targets.patch
> +

I or @bgamari should email upstream cause the default behavior is insane.

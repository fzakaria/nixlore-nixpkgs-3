From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 20171130 -> 20181113
Date: Sun, 25 Nov 2018 21:56:07 +0000
Message-ID: <51007.rc236091798@nixpkgs.nixlore.dev>
In-Reply-To: <51007.rc236058980@nixpkgs.nixlore.dev>
References: <51007@nixpkgs.nixlore.dev> <51007.rc236058980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51007#discussion_r236091798
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sunxi-tools/default.nix b/pkgs/development/tools/sunxi-tools/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchFromGitHub, pkgconfig, libusb, zlib }:
>  
>  stdenv.mkDerivation {
> -  name = "sunxi-tools-20171130";
> +  name = "sunxi-tools-20181113";

Indeed, and in fact this sounds very problematic. More so, I don't think a lot of nix devs are interested in ensuring `nix-env` works properly, so :+1:  for bringing this to my attention.

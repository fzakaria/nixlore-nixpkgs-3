From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Thu, 15 Nov 2018 02:07:14 +0000
Message-ID: <49770.rc233690630@nixpkgs.nixlore.dev>
In-Reply-To: <49770.patch.9c37c5f4d322@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev> <49770.patch.9c37c5f4d322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#discussion_r233690630
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dvtm/default.nix b/pkgs/tools/misc/dvtm/default.nix
> @@ -1,20 +1,29 @@
> [...]
> +{ stdenv, fetchpatch, fetchurl, ncurses, customConfig ? null }:
>  
>  stdenv.mkDerivation rec {
>  
> -  name = "dvtm-0.15";
> +  name = "dvtm-unstable-2018-03-31";
>  
>    src = fetchurl {

Why not use `fetchFromGitHub`?

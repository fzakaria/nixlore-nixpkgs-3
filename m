From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Wed, 22 Aug 2018 11:20:56 +0000
Message-ID: <45412.rc211917760@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.9080b2eadff0@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.9080b2eadff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r211917760
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-server/default.nix b/pkgs/games/minecraft-server/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name    = "minecraft-server-${version}";
> -  version = "1.12.2";
> +  version = "1.13.0";

Please make it possible to have the minecraft server available for both versions 1.12 and 1.13 and set the default to 1.12 for now. 
Personally, I'm running a modded minecraft server on NixOS and as it seems, 1.12 will stay for a while, since the mods are not getting ported that fast.

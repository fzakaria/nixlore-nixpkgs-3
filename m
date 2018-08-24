From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Fri, 24 Aug 2018 17:21:29 +0000
Message-ID: <45412.rc212697407@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc211917760@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc211917760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r212697407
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

Yes, exactly.

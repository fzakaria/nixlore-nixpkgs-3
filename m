From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 08:51:41 +0000
Message-ID: <81124.rc396068954@nixpkgs.nixlore.dev>
In-Reply-To: <81124.rc396066862@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev> <81124.rc396066862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#discussion_r396068954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -9,12 +9,15 @@
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
> -  pname = "zathura-core";
> +  pname = "zathura";

Upstream's project name for this is: https://pwmt.org/projects/zathura/download/ - `zathura`, not `zathura_core`.

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 08:24:47 +0000
Message-ID: <81124.rc396066862@nixpkgs.nixlore.dev>
In-Reply-To: <81124.patch.f620961990c1@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev> <81124.patch.f620961990c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#discussion_r396066862
X-GitHub-Login: veprbl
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

Then would it make sense to also rename the `zathura_core` attribute to `zathura`.

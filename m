From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 14:28:41 +0000
Message-ID: <81124.rc396099864@nixpkgs.nixlore.dev>
In-Reply-To: <81124.rc396066862@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev> <81124.rc396066862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#discussion_r396099864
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

@doronbehar Here is a `zathura_core` attribute (inside a private scope):
https://github.com/NixOS/nixpkgs/blob/2cd18aba94dd500eb3693d4882f7d19b9caaf18b/pkgs/applications/misc/zathura/default.nix#L11

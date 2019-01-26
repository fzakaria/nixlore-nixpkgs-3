From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-{circle,square}: 18.09.19 -> 19.01.24
Date: Sat, 26 Jan 2019 02:09:54 +0000
Message-ID: <54604.rc251183838@nixpkgs.nixlore.dev>
In-Reply-To: <54604.patch.e71d88eb4267@nixpkgs.nixlore.dev>
References: <54604@nixpkgs.nixlore.dev> <54604.patch.e71d88eb4267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54604#discussion_r251183838
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/numix-icon-theme-circle/default.nix b/pkgs/data/icons/numix-icon-theme-circle/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub, gtk3, numix-icon-theme }:
>  
>  stdenv.mkDerivation rec {
> -  version = "18.09.19";
> +  version = "19.01.24";
>  
>    package-name = "numix-icon-theme-circle";

Probably should switch to using `pname`.

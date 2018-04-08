From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Sun, 08 Apr 2018 11:08:25 +0000
Message-ID: <38342.rc179943987@nixpkgs.nixlore.dev>
In-Reply-To: <38342.patch.5a2aea065678@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev> <38342.patch.5a2aea065678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r179943987
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
> @@ -5,7 +5,7 @@ with lib;
>  let
>    cfg = config.boot.loader.raspberryPi;
>  
> -  builder = pkgs.substituteAll {
> +  builder_generic = pkgs.substituteAll {

The naming convention is camelCase, i.e. `builderGeneric`.

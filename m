From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raspberrypi-bootloader: allow custom target directory and support 64-bit Raspberry Pi 3
Date: Sun, 21 Oct 2018 14:47:41 +0000
Message-ID: <47250.rc226865532@nixpkgs.nixlore.dev>
In-Reply-To: <47250.patch.5573b2fdf3cd@nixpkgs.nixlore.dev>
References: <47250@nixpkgs.nixlore.dev> <47250.patch.5573b2fdf3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47250#discussion_r226865532
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
> @@ -1,13 +1,15 @@
> -{ config, pkgs, configTxt }:
> +{ pkgs, version, configTxt }:
>  
>  let
>    cfg = config.boot.loader.raspberryPi;

I dropped this line when applying to make it evaluate.

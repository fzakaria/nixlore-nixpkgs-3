From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raspberrypi-bootloader: allow custom target directory and support 64-bit Raspberry Pi 3
Date: Sun, 21 Oct 2018 19:57:47 +0000
Message-ID: <47250.rc226875868@nixpkgs.nixlore.dev>
In-Reply-To: <47250.rc226865532@nixpkgs.nixlore.dev>
References: <47250@nixpkgs.nixlore.dev> <47250.rc226865532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47250#discussion_r226875868
X-GitHub-Login: lopsided98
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

Oops, sorry, I had fixed this on my production branch, but I forgot to apply it to the PR.

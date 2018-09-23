From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] U-Boot: Add Orange Pi Zero Plus2 (H5) build
Date: Sun, 23 Sep 2018 02:21:18 +0000
Message-ID: <47187.rc219686610@nixpkgs.nixlore.dev>
In-Reply-To: <47187.patch.0501360c21cf@nixpkgs.nixlore.dev>
References: <47187@nixpkgs.nixlore.dev> <47187.patch.0501360c21cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47187#discussion_r219686610
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -158,6 +158,13 @@ in rec {
>      filesToInstall = ["u-boot-sunxi-with-spl.bin"];
>    };
>  
> +  ubootOrangePiZeroPlus2H5 = buildUBoot rec {

`ubootOrangePiZeroPlus2H5` would come before `ubootOrangePiPc` in alphabetic order.

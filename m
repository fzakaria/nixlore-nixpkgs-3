From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: use upstream U-Boot
Date: Fri, 29 Nov 2019 09:56:54 +0000
Message-ID: <74580.rc352056908@nixpkgs.nixlore.dev>
In-Reply-To: <74580.patch.4d6921a5d807@nixpkgs.nixlore.dev>
References: <74580@nixpkgs.nixlore.dev> <74580.patch.4d6921a5d807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74580#discussion_r352056908
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -31,6 +32,7 @@ let
>          url = https://github.com/dezgeg/u-boot/commit/extlinux-path-length-2018-03.patch;
>          sha256 = "07jafdnxvqv8lz256qy29agjc2k1zj5ad4k28r1w5qkhwj4ixmf8";
>        })
> +      ./0001-rockchip-allow-loading-larger-kernels.patch

has this been sent upstream? If yes, we should `fetchurl` instead.

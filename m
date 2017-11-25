From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 17:00:22 +0000
Message-ID: <32031.rc153049945@nixpkgs.nixlore.dev>
In-Reply-To: <32031.rc153049513@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.rc153049513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153049945
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -18,17 +18,15 @@ with lib;
>  
>    };
>  
> -  config = {
> -
> -    boot.loader.grub.version = 2;
> -
> +  config = rec {

Shouldn't it also be '2' for aarch64?

From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Tue, 27 Feb 2018 21:53:29 +0000
Message-ID: <35188.rc171079181@nixpkgs.nixlore.dev>
In-Reply-To: <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev> <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#discussion_r171079181
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -255,6 +255,10 @@ in
>        '';
>      };
>  
> +    isoImage.unionfs = mkEnableOption {
> +      descritpion = "Use unionfs instead of default overlayfs";

^T

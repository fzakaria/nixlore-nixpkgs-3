From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:52:05 +0000
Message-ID: <84122.rc405212752@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405212752
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -218,16 +225,16 @@ in pkgs.vmTools.runInLinuxVM (
> [...]
> -        mkdir -p /mnt/boot
> -        mkfs.vfat -n ESP /dev/vda1
> -        mount /dev/vda1 /mnt/boot
> -      ''}
> +      mkdir -p /mnt/boot
> +      mkfs.vfat -n ESP /dev/vda1
> +      mount /dev/vda1 /mnt/boot
> +    ''}

This must be indented

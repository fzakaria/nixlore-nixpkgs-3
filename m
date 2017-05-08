From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add option for copytoram
Date: Mon, 08 May 2017 08:39:10 +0000
Message-ID: <25611.rc115198972@nixpkgs.nixlore.dev>
In-Reply-To: <25611.patch.334ac4f04307@nixpkgs.nixlore.dev>
References: <25611@nixpkgs.nixlore.dev> <25611.patch.334ac4f04307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25611#discussion_r115198972
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -50,6 +50,13 @@ let
>      LINUX /boot/bzImage
>      APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} nomodeset
>      INITRD /boot/initrd
> +
> +    # A variant to boot with 'copytoram

`'copytoram` -> `'copytoram'`

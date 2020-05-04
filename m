From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 19:14:11 +0000
Message-ID: <85029.rc419666569@nixpkgs.nixlore.dev>
In-Reply-To: <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r419666569
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -189,9 +189,14 @@ let
>            mkdir /boot/grub
>            echo '(hd0) /dev/vda' > /boot/grub/device.map
>  
> -          # Install GRUB and generate the GRUB boot menu.
> +          # Install bootloader

So this is not grub-specific anymore? I still see grub-specifics above…

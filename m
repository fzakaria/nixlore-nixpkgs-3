From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Mon, 16 Jul 2018 20:56:39 +0000
Message-ID: <33686.rc202822048@nixpkgs.nixlore.dev>
In-Reply-To: <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r202822048
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -234,13 +416,45 @@ in
> [...]
> -        The splash image to use in the bootloader.
> +        The splash image to use in the legacy-boot bootloader.
> +      '';
> +    };
> +
> +    isoImage.grubTheme = mkOption {
> +      # FIXME : use upstream url, obviously.
> +      # FIXME : Probably put in all-packages.

yes please! :-) One might want to use that theme after installation, too.

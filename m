From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Mon, 15 Jun 2020 15:16:08 +0000
Message-ID: <85895.rc440251339@nixpkgs.nixlore.dev>
In-Reply-To: <85895.patch.8665b5ab9186@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.patch.8665b5ab9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r440251339
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -60,6 +60,7 @@ let
>        inherit (efi) canTouchEfiVariables;
>        inherit (cfg)
>          version extraConfig extraPerEntryConfig extraEntries forceInstall useOSProber
> +        extraGrubInstallArgs

This style is nice for keeping the diff clean.  But I would prefer that the lines were similar lengths, or if similar things were grouped together.

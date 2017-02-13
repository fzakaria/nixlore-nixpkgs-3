From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub: add grub.useOsprober option
Date: Mon, 13 Feb 2017 13:36:16 +0000
Message-ID: <22558.rc100793681@nixpkgs.nixlore.dev>
In-Reply-To: <22558.patch.131eb1d3dab5@nixpkgs.nixlore.dev>
References: <22558@nixpkgs.nixlore.dev> <22558.patch.131eb1d3dab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22558#discussion_r100793681
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -265,6 +267,14 @@ in
>          '';
>        };
>  
> +      useOsprober = mkOption {

Maybe rename this to `useOSProber`?

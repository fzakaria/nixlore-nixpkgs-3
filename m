From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 20:13:43 +0000
Message-ID: <83678.rc463244968@nixpkgs.nixlore.dev>
In-Reply-To: <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463244968
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -426,6 +427,19 @@ in
> [...]
>        };
> 
> +      theme = mkOption {
> +        type = types.nullOr types.path;
> +        example = "<literal>[ pkgs.nixos-grub2-theme ]</literal>";
> +        default = null;
> +        description = ''
> +          Grub theme to be applied

```suggestion
          Grub theme to be used.
```

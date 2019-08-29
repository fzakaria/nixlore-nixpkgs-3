From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change ISO image defaults
Date: Thu, 29 Aug 2019 22:09:37 +0000
Message-ID: <67305.rc319291990@nixpkgs.nixlore.dev>
In-Reply-To: <67305.rc316932701@nixpkgs.nixlore.dev>
References: <67305@nixpkgs.nixlore.dev> <67305.rc316932701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67305#discussion_r319291990
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -13,9 +13,7 @@ with lib;
>        enable = true;
>        enableQt4Support = false;
>      };
> -
> -    # Enable touchpad support for many laptops.
> -    synaptics.enable = true;
> +    libinput.enable = true;

@adisbladis That is precisely what I meant.

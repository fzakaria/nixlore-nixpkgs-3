From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: change serial bit rate to 115200
Date: Sun, 24 Mar 2019 11:38:01 +0000
Message-ID: <58196.rc268429507@nixpkgs.nixlore.dev>
In-Reply-To: <58196.patch.0d67c6a52bcf@nixpkgs.nixlore.dev>
References: <58196@nixpkgs.nixlore.dev> <58196.patch.0d67c6a52bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58196#discussion_r268429507
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -88,7 +88,7 @@ let
>    #     result in incorrect boot entries.
>  
>    baseIsolinuxCfg = ''
> -    SERIAL 0 38400
> +    SERIAL 0 115200

I don't know if this has some goofy side effects, but +1 -- I've made this patch on my own before :)

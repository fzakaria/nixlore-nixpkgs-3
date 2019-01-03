From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: 3.3.2872 -> 3.5.2881
Date: Thu, 03 Jan 2019 20:22:59 +0000
Message-ID: <53344.rc245122176@nixpkgs.nixlore.dev>
In-Reply-To: <53344.patch.8710f71fc6ae@nixpkgs.nixlore.dev>
References: <53344@nixpkgs.nixlore.dev> <53344.patch.8710f71fc6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53344#discussion_r245122176
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -15,9 +16,10 @@ let
>      freetype
>      gdk_pixbuf
>      glib
> -    gnome2.GConf
> -    gtk2
> +    gtk3
> +    at_spi2_atk

```suggestion
    at-spi2-atk
```
That attribute is an old alias.

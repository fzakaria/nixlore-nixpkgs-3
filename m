From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-13: init
Date: Fri, 29 Dec 2017 00:18:41 +0000
Message-ID: <32763.rc159013854@nixpkgs.nixlore.dev>
In-Reply-To: <32763.rc159013443@nixpkgs.nixlore.dev>
References: <32763@nixpkgs.nixlore.dev> <32763.rc159013443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32763#discussion_r159013854
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce4-13/xfce4-terminal/default.nix b/pkgs/desktops/xfce4-13/xfce4-terminal/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +mkXfceDerivation rec {
> +  category = "apps";
> +  pname = "xfce4-terminal";
> +  version = "0.8.6";
> +
> +  sha256 = "1a0b2ih552zhbbx1fc5ad80nafvkc5my3gw89as4mvycnhyd5inj";
> +
> +  buildInputs = [ gtk3 libxfce4ui vte ];

It isn't. Just built `xfce4-13.xfce4-terminal`, runs without `wrapGAppsHook` set.

![screenshot_2017-12-29_00-18-06](https://user-images.githubusercontent.com/1643293/34426382-cae1604a-ec2d-11e7-8ad4-9a3362246e69.png)

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 22:52:12 +0000
Message-ID: <47764.rc305639723@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620875@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305639723
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,232 @@
> [...]
> +            symbolsFile = /path/to/my/layout;
> +          };
> +        }
> +      '';
> +      description = ''
> +        Extra custom layouts that will be included in the xkb configuration.
> +        Information on how to create a new layout can be found here:
> +        https://www.x.org/releases/current/doc/xorg-docs/input/XKB-Enhancing.html#Defining_New_Layouts

Should be fixed now.

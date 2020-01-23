From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Thu, 23 Jan 2020 18:06:19 +0000
Message-ID: <78319.rc370272785@nixpkgs.nixlore.dev>
In-Reply-To: <78319.rc370063296@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev> <78319.rc370063296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#discussion_r370272785
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      In order to install VVVVVV, you must first download the game's
> +      data file (data.zip) as it is not released freely.
> +      Once you have downloaded the file, place it in your current
> +      directory, use the following command and re-run the installation:
> +      nix-prefetch-url file://\$PWD/data.zip
> +    '';
> +  } else fetchurl {
> +    url = https://thelettervsixtim.es/makeandplay/data.zip;

There's a general exception to the license that this is distributable with the "Make and Play Edition" on Linux distributions: https://github.com/TerryCavanagh/VVVVVV/issues/20#issuecomment-577424126

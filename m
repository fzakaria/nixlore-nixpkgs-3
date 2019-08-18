From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: fix malformed meta.maintainers
Date: Sun, 18 Aug 2019 19:40:01 +0000
Message-ID: <66842.rc314999458@nixpkgs.nixlore.dev>
In-Reply-To: <66842.patch.0281599ad264@nixpkgs.nixlore.dev>
References: <66842@nixpkgs.nixlore.dev> <66842.patch.0281599ad264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66842#discussion_r314999458
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>      description = "Assistive Technology Service Provider Interface protocol definitions and daemon for D-Bus";
>      homepage = https://gitlab.gnome.org/GNOME/at-spi2-core;
>      license = licenses.lgpl2Plus; # NOTE: 2018-06-06: Please check the license when upstream sorts-out licensing: https://gitlab.gnome.org/GNOME/at-spi2-core/issues/2
> -    maintainers = with maintainers; [ jtojnar gnome3.maintainers ];
> +    maintainers = with maintainers; [ jtojnar ] ++ gnome3.maintainers;

jtojnar is already a member of the gnome3 maintainers list

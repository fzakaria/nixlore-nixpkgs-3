From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.2.3 -> 1.2.8
Date: Tue, 26 Feb 2019 02:32:08 +0000
Message-ID: <56390.rc260103647@nixpkgs.nixlore.dev>
In-Reply-To: <56390.patch.5dc9fec732d3@nixpkgs.nixlore.dev>
References: <56390@nixpkgs.nixlore.dev> <56390.patch.5dc9fec732d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56390#discussion_r260103647
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -37,7 +37,7 @@ in stdenv.mkDerivation rec {
>      bash-completion cairo freetype fontconfig pango
>    ];
>  
> -  LC_ALL = "en_US.UTF-8"; # For po/make-images
> +  LC_ALL = "C.UTF-8"; # For po/make-images

Do we actually have to set this?

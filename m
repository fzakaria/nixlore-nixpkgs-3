From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Wed, 31 Jul 2019 05:39:37 +0000
Message-ID: <65473.rc309045567@nixpkgs.nixlore.dev>
In-Reply-To: <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r309045567
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>        which
>      ];
>      runtime_lib_paths = lib.makeLibraryPath [
> -      gtk2 glib
> +      gtk3 glib

does this no longer depend on `gtk2`? (changelog?)

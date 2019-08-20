From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 20:57:31 +0000
Message-ID: <67076.rc315899755@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc315845773@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc315845773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315899755
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, openal, curl, libogg, libvorbis
> +, SDL2, SDL2_image, zlib
> +, unfree_assets ? false }:
> +
> +with stdenv.lib;
> +
> +let
> +  pname = "keeperrl";

 I agree, `pname` should be in the body of the derivation

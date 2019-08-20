From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 18:42:39 +0000
Message-ID: <67076.rc315845773@nixpkgs.nixlore.dev>
In-Reply-To: <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315845773
X-GitHub-Login: jonringer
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

looks like this isn't used anywhere, however, i think most people prefer the use of pname over the explicit use of the name in general.

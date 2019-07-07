From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Sun, 07 Jul 2019 17:35:31 +0000
Message-ID: <64408.rc300877281@nixpkgs.nixlore.dev>
In-Reply-To: <64408.rc300851681@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev> <64408.rc300851681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#discussion_r300877281
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nxengine/default.nix b/pkgs/games/nxengine/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, SDL_ttf
> +}:
> +
> +# Note that this only includes the game engine, not the game data.
> +# For the game data, see the website.
> +
> +stdenv.mkDerivation rec {
> +  name = "nxengine-${version}";

Replaced with pname.  Thanks!

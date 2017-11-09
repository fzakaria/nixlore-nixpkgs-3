From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: init at git-2017-11-02
Date: Thu, 09 Nov 2017 14:29:58 +0000
Message-ID: <31184.rc149976122@nixpkgs.nixlore.dev>
In-Reply-To: <31184.patch.9e7b91685230@nixpkgs.nixlore.dev>
References: <31184@nixpkgs.nixlore.dev> <31184.patch.9e7b91685230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31184#discussion_r149976122
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, SDL, SDL_image, SDL_ttf
> +, freetype, tcl, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "openmsx-${version}";
> +  version = "git-2017-11-02";

Why not 0.14.0? (https://github.com/openMSX/openMSX/releases/tag/RELEASE_0_14_0)

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keeperrl: init at 2019-10-21
Date: Sun, 27 Oct 2019 23:22:42 +0000
Message-ID: <72051.rc339370580@nixpkgs.nixlore.dev>
In-Reply-To: <72051.rc339339240@nixpkgs.nixlore.dev>
References: <72051@nixpkgs.nixlore.dev> <72051.rc339339240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72051#discussion_r339370580
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, fetchFromGitHub, SDL2, SDL2_image, openal, libvorbis, zlib, curl,
> +  libGL, makeWrapper, boost, makeDesktopItem }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "keeperrl";

Wouldn't it make more sense to include unstable in the version as `version = "unstable-2019-10-21"`?

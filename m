From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Fri, 13 Sep 2019 08:30:29 +0000
Message-ID: <65438.rc324086763@nixpkgs.nixlore.dev>
In-Reply-To: <65438.rc319721953@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.rc319721953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r324086763
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub,  makeDesktopItem, ncurses, libX11, boost, cmake }:
> +
> +let
> +  pname = "tome2";
> +  description = "A dungeon crawler similar to Angband, based on the works of Tolkien.";
> +
> +  desktop = makeDesktopItem {

Fixed — I hope that's the right way to do it.

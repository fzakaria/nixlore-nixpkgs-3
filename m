From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sat, 27 Jul 2019 19:06:53 +0000
Message-ID: <65438.rc307974728@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r307974728
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchFromGitHub,  makeDesktopItem, ncurses, libX11, boost, cmake }:
> +
> +let
> +  pname = "tome2";
> +  desc = "A dungeon crawler similar to Angband, based on the works of Tolkien.";

Call this `description`, and then on line 42 you can just say `inherit description`.

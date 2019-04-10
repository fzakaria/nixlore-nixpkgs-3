From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.22.1 -> 0.23.2
Date: Wed, 10 Apr 2019 21:45:38 +0000
Message-ID: <59246.rc274177298@nixpkgs.nixlore.dev>
In-Reply-To: <59246.rc273936444@nixpkgs.nixlore.dev>
References: <59246@nixpkgs.nixlore.dev> <59246.rc273936444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59246#discussion_r274177298
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses
> +{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, python37, zlib, pkgconfig, ncurses, curl

I went with python37 to be a bit more explicit, but happy to use python3 if it's more idiomatic. Updated.

Oops, curl wasn't supposed to be in there. That was from some earlier testing. Removed.

Thanks!

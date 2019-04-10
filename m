From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.22.1 -> 0.23.2
Date: Wed, 10 Apr 2019 19:28:06 +0000
Message-ID: <59275.rc274121184@nixpkgs.nixlore.dev>
In-Reply-To: <59275.patch.a77fc8e734f7@nixpkgs.nixlore.dev>
References: <59275@nixpkgs.nixlore.dev> <59275.patch.a77fc8e734f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59275#discussion_r274121184
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,29 +1,36 @@
> -{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses
> +{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses, python, pythonPackages

is there a better way than adding `pythonPackages` as a parameter when I only need `pythonPackages.pyyaml` in `nativeBuildInputs`?

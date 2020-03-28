From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Sat, 28 Mar 2020 10:47:32 +0000
Message-ID: <82786.rc399647974@nixpkgs.nixlore.dev>
In-Reply-To: <82786.rc399633355@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev> <82786.rc399633355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#discussion_r399647974
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/grv/default.nix b/pkgs/applications/version-management/git-and-tools/grv/default.nix
> @@ -1,29 +1,44 @@
> [...]
> +{ stdenv, buildGoPackage, fetchFromGitHub, curl, ncurses, pkgconfig, readline
> +, cmake }:
>  let
> -  version = "0.3.1";
> +  version = "0.3.2";
>  in
>  buildGoPackage {
>    pname = "grv";

LGTM

From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbdd: bump revision
Date: Thu, 03 Jan 2019 02:54:35 +0000
Message-ID: <53211.rc244905204@nixpkgs.nixlore.dev>
In-Reply-To: <53211.rc244859048@nixpkgs.nixlore.dev>
References: <53211@nixpkgs.nixlore.dev> <53211.rc244859048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53211#discussion_r244905204
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/kbdd/default.nix b/pkgs/applications/window-managers/kbdd/default.nix
> @@ -1,12 +1,13 @@
> -{ stdenv, fetchgit, pkgconfig, dbus-glib, autoreconfHook, xorg }:
> +{ stdenv, fetchFromGitHub, pkgconfig, dbus-glib, autoreconfHook, xorg }:
>  
>  stdenv.mkDerivation rec {
>    name = "kbdd";

Fixed. Thanks.

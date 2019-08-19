From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome-video-effects:_0.4.3_=E2=86=92_0.5.0?=
Date: Mon, 19 Aug 2019 16:41:30 +0000
Message-ID: <66934.rc315306373@nixpkgs.nixlore.dev>
In-Reply-To: <66934.patch.b80da194fd9d@nixpkgs.nixlore.dev>
References: <66934@nixpkgs.nixlore.dev> <66934.patch.b80da194fd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66934#discussion_r315306373
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnome-video-effects/default.nix b/pkgs/development/libraries/gnome-video-effects/default.nix
> @@ -1,20 +1,20 @@
> -{ stdenv, fetchurl, pkgconfig, intltool, gnome3 }:
> -let
> +{ stdenv, fetchurl, pkgconfig, meson, ninja, gettext, gnome3 }:

Can we have one per line?

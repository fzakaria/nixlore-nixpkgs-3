From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add support for cmt (Chromium Multitouch drivers), custom drivers for chromebooks.
Date: Fri, 09 Aug 2019 03:09:57 +0000
Message-ID: <66195.rc312315751@nixpkgs.nixlore.dev>
In-Reply-To: <66195.r272926472@nixpkgs.nixlore.dev>
References: <66195@nixpkgs.nixlore.dev> <66195.r272926472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66195#discussion_r312315751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xf86-input-cmt/default.nix b/pkgs/os-specific/linux/xf86-input-cmt/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, xorgserver, xorgproto,
> +  utilmacros, libgestures, libevdevc, chromium-xorg-conf }:

`chromium-xorg-conf` is never used

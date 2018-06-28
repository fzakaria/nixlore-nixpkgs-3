From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Thu, 28 Jun 2018 21:39:25 +0000
Message-ID: <42574.rc198995044@nixpkgs.nixlore.dev>
In-Reply-To: <42574.rc198961265@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.rc198961265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r198995044
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, lib, qt5, makeWrapper, fetchurl, makeDesktopItem }:

I just followed this guide https://nixos.wiki/wiki/Packaging/Binaries

If i remove qt5, the package don't build, tried to fix it with "qt5.callPackage" but than i get undefined variable qt5 or undefined variable qtbase.

edited: copy paste error

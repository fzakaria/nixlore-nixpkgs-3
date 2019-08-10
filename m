From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: 2019-01-16 -> 1.5.5
Date: Sat, 10 Aug 2019 12:12:26 +0000
Message-ID: <66389.rc312700958@nixpkgs.nixlore.dev>
In-Reply-To: <66389.patch.c39818d3dcaf@nixpkgs.nixlore.dev>
References: <66389@nixpkgs.nixlore.dev> <66389.patch.c39818d3dcaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66389#discussion_r312700958
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -1,26 +1,24 @@
> -{ stdenv, fetchsvn, wrapQtAppsHook, pkgconfig, cmake, qtbase, cairo, pixman,
> +{ stdenv, fetchurl, wrapQtAppsHook, pkgconfig, cmake, qtbase, cairo, pixman,

```suggestion
{ stdenv, fetchurl, mkDerivation, pkgconfig, cmake, qtbase, cairo, pixman,
```

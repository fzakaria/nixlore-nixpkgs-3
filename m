From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix missing app icon and name when running under Wayland
Date: Sat, 31 Aug 2019 10:09:56 +0000
Message-ID: <67732.rc319718828@nixpkgs.nixlore.dev>
In-Reply-To: <67732.rc319584858@nixpkgs.nixlore.dev>
References: <67732@nixpkgs.nixlore.dev> <67732.rc319584858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67732#discussion_r319718828
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, mkDerivation, fetchurl, cmake, ninja, coin3d, xercesc, ode, eigen, qt5, opencascade-occt, gts
> -, hdf5, vtk, medfile, zlib, python3Packages, swig, gfortran, libXmu
> -, soqt, libf2c, libGLU, makeWrapper, pkgconfig
> +{ stdenv, mkDerivation, fetchurl, fetchpatch, cmake, ninja, coin3d, xercesc, ode
> +, eigen, qt5, opencascade-occt, gts, hdf5, vtk, medfile, zlib, python3Packages

This is what I meant precisely https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-520915488

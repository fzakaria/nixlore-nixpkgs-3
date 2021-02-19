From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Fri, 19 Feb 2021 13:22:13 +0000
Message-ID: <75866.rc579180542@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.455cb9f91384@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.455cb9f91384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r579180542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -1,7 +1,8 @@
>  { lib, mkDerivation, fetchFromGitHub, fetchpatch, cmake, ninja, coin3d,
>  xercesc, ode, eigen, qtbase, qttools, qtwebengine, qtxmlpatterns, wrapQtAppsHook,
>  opencascade-occt, gts, hdf5, vtk, medfile, zlib, python3Packages, swig,
> -gfortran, libXmu, soqt, libf2c, libGLU, makeWrapper, pkg-config, mpi ? null }:
> +gfortran, libXmu, soqt, libf2c, libGLU, makeWrapper, pkg-config, mpi,
> +spaceNavSupport ? true, libspnav, qtx11extras }:
>  
>  assert mpi != null;

```suggestion
```

no longer needed.

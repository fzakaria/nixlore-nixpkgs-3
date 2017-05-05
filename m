From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:15:44 +0000
Message-ID: <25480.rc114992995@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114988425@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114988425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114992995
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchgit, pkgconfig, cmake, gnumake, glibc
> +, enableJpeg ? false, libjpeg

@7c6f434c should `gnumake` also be added to the build inputs? Can `gnumake` build on Darwin?

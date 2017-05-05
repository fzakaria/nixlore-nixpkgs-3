From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:05:01 +0000
Message-ID: <25480.rc114990951@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114988425@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114988425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114990951
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchgit, pkgconfig, cmake, gnumake, glibc
> +, enableJpeg ? false, libjpeg

@7c6f434c , I am also including options as to whether to build documentation or examples as we speak, both of which are not literally mapped to dependency libraries. I'd like to keep the naming congruent and uniform, but if you think it'd be better as a non-uniform naming schema, please let me know and I can change it!

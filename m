From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:09:04 +0000
Message-ID: <25480.rc114991736@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114988425@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114988425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114991736
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchgit, pkgconfig, cmake, gnumake, glibc
> +, enableJpeg ? false, libjpeg

OK, if you do need CMake flags (as opposed to just passing `null` instead of some buildInputs) and there are also documentation/examples flags, then this makes more sense.

Your PR definitely looked like you wanted to use the expression as-is, if you have immediate plans to update the expression, comment on the PR after pushing everything (GitHub notifications about force-pushes to PRs work in some weird way).

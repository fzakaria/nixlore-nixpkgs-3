From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Fri, 06 Dec 2019 07:04:29 +0000
Message-ID: <66390.rc354689608@nixpkgs.nixlore.dev>
In-Reply-To: <66390.rc354611708@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.rc354611708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r354689608
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, mkDerivation, fetchFromGitHub, libpng, gsl, libsndfile, lzo,
> +qmake, qttools, qtbase, qtmultimedia,
> +opencl ? true, opencl-clhpp ? null, ocl-icd ? null }:

Done, I went for "withOpenCL" because I felt a mild preference.

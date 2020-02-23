From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix R
Date: Sun, 23 Feb 2020 23:46:35 +0000
Message-ID: <80759.rc383051570@nixpkgs.nixlore.dev>
In-Reply-To: <80759.rc383051464@nixpkgs.nixlore.dev>
References: <80759@nixpkgs.nixlore.dev> <80759.rc383051464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80759#discussion_r383051570
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -7,7 +7,6 @@
>  # R as of writing does not support outputting both .so and .a files; it outputs:
>  #     --enable-R-static-lib conflicts with --enable-R-shlib and will be ignored
>  , static ? false
> -, javaSupport ? (!stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isAarch64)

Oh sorry, I missed that part of your PR description.

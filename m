From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Thu, 07 May 2020 23:21:49 +0000
Message-ID: <85522.rc421848832@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc421664500@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc421664500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r421848832
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/build_packages.sh b/pkgs/development/r-modules/build_packages.sh
> @@ -0,0 +1,27 @@
> +#!/bin/sh

It's a test script to build packages. I used it to test all of the packages. Complements the generation of all the packages created by generate-r-packages.R. Intended for use by someone updating all the R packages, not a user trying to install some.

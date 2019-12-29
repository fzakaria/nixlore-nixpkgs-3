From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.graph-tool: 2.27 -> 2.29
Date: Sun, 29 Dec 2019 22:37:47 +0000
Message-ID: <76506.rc361876371@nixpkgs.nixlore.dev>
In-Reply-To: <76506.patch.bf208c8bba9e@nixpkgs.nixlore.dev>
References: <76506@nixpkgs.nixlore.dev> <76506.patch.bf208c8bba9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76506#discussion_r361876371
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, python, cairomm, sparsehash, pycairo, autoreconfHook
> -, pkgconfig, boost, expat, scipy, cgal, gmp, mpfr
> +, pkg-config, boost, expat, scipy, cgal, gmp, mpfr

You also need to fix the parameter in pkgs/top-level/python-packages.nix to fix the eval

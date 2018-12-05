From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leela-zero: init at 0.16
Date: Wed, 05 Dec 2018 12:03:00 +0000
Message-ID: <51562.rc239038397@nixpkgs.nixlore.dev>
In-Reply-To: <51562.patch.b47d83f793c3@nixpkgs.nixlore.dev>
References: <51562@nixpkgs.nixlore.dev> <51562.patch.b47d83f793c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51562#discussion_r239038397
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, fetchFromGitHub, cmake, boost, eigen, opencl-headers,
> +ocl-icd, zlib, openblas }:

Use this formatting style:
```
{ stdenv, fetchurl, fetchFromGitHub, cmake, boost, eigen
, opencl-headers ,ocl-icd, zlib, openblas }:
```

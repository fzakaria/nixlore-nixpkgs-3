From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: 2015-11-09 -> 2019-02-07
Date: Wed, 15 Jan 2020 03:09:04 +0000
Message-ID: <77703.rc366678195@nixpkgs.nixlore.dev>
In-Reply-To: <77703.patch.13555cb1ceb5@nixpkgs.nixlore.dev>
References: <77703@nixpkgs.nixlore.dev> <77703.patch.13555cb1ceb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77703#discussion_r366678195
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -1,26 +1,26 @@
> -{ stdenv, fetchFromGitHub, fetchurl, nasm, perl, python, libuuid, mtools, makeWrapper }:
> +{ stdenv, fetchFromRepoOrCz, fetchurl, nasm, perl, python3, libuuid, mtools, makeWrapper }:
>  
>  stdenv.mkDerivation {
> -  name = "syslinux-2015-11-09";
> +  name = "syslinux-2019-02-06";

[`05ac953c23f90b2328d393f7eecde96e41aed067`](https://repo.or.cz/syslinux.git/commit/05ac953c23f90b2328d393f7eecde96e41aed067) is `2019-02-20`

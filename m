From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Mon, 26 Jun 2017 05:47:42 +0000
Message-ID: <26818.rc123930883@nixpkgs.nixlore.dev>
In-Reply-To: <26818.patch.071803955e01@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev> <26818.patch.071803955e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#discussion_r123930883
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/default.nix b/pkgs/development/compilers/llvm/4/default.nix
> @@ -1,4 +1,4 @@
> -{ newScope, stdenv, cmake, libxml2, python2, isl, fetchurl, overrideCC, wrapCC, darwin, ccWrapperFun }:
> +{ lowPrio, newScope, stdenv, cmake, libxml2, python2, isl, fetchurl, overrideCC, wrapCC, darwin, ccWrapperFun }:

I could be missing something but there's no reference to lowPrio

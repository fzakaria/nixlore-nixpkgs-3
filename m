From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Fri, 03 Aug 2018 21:15:58 +0000
Message-ID: <44386.rc207669763@nixpkgs.nixlore.dev>
In-Reply-To: <44386.rc207439426@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev> <44386.rc207439426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386#discussion_r207669763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlton/20130715.nix b/pkgs/development/compilers/mlton/20130715.nix
> @@ -0,0 +1,119 @@
> +{ stdenv, fetchurl, patchelf, gmp }:
> +
> +let
> +  version = "20130715";
> +
> +  usr_prefix = if stdenv.isDarwin then "usr/local" else "usr";
> +
> +  dynamic_linker =

Nice, I'll change that.

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 12:03:17 +0000
Message-ID: <86843.rc420736784@nixpkgs.nixlore.dev>
In-Reply-To: <86843.patch.0d0f475f27b0@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.patch.0d0f475f27b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420736784
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -1,34 +1,51 @@
> -{ stdenv, makeStaticLibraries,
> +{ gccStdenv, lib, makeStaticLibraries, callPackage,

Is `callPackage` needed here?

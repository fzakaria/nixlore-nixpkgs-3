From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pharo: Simple fix for Iceberg
Date: Tue, 18 Dec 2018 09:29:28 +0000
Message-ID: <52466.rc242461291@nixpkgs.nixlore.dev>
In-Reply-To: <52466.patch.0cf46baefe87@nixpkgs.nixlore.dev>
References: <52466@nixpkgs.nixlore.dev> <52466.patch.0cf46baefe87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52466#discussion_r242461291
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/vms.nix b/pkgs/development/pharo/vm/vms.nix
> @@ -1,4 +1,4 @@
> -{ cmake, stdenv, fetchurl, bash, unzip, glibc, openssl, gcc, libGLU_combined, freetype, xorg, alsaLib, cairo, libuuid, autoreconfHook, gcc48, fetchFromGitHub, makeWrapper} @args:
> +{ cmake, stdenv, fetchurl, bash, unzip, glibc, openssl, gcc, libgit2, libGLU_combined, freetype, xorg, alsaLib, cairo, libuuid, autoreconfHook, gcc48, fetchFromGitHub, makeWrapper} @args:

unused here.

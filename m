From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Fri, 14 Oct 2016 15:39:57 +0000
Message-ID: <19457.rc83447750@nixpkgs.nixlore.dev>
In-Reply-To: <19457.rc83372087@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.rc83372087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r83447750
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,54 +1,88 @@
> -{stdenv, glibc, fetchFromGitHub, llvm, makeWrapper, openssl, pcre2, coreutils }:
> +{ stdenv, fetchFromGitHub, llvm, makeWrapper, pcre2, coreutils, which, libressl,
> +  cc ? stdenv.cc, lto ? !stdenv.isDarwin }:
>  
>  stdenv.mkDerivation {
> -  name = "ponyc-2016-07-26";
> +  name = "ponyc-0.5.0";

Done.

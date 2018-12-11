From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 23:26:05 +0000
Message-ID: <51887.rc240830640@nixpkgs.nixlore.dev>
In-Reply-To: <51887.rc240822430@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.rc240822430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240830640
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchFromGitHub,
> +  cmake, boost, gmp, llvmPackages_7, sqlite, python3,
> +  ocamlPackages, mpfr, ppl, doxygen, graphviz }:

Sorry, I meant to link to the correct section, but made a mistake. This is what I meant. I think multiple lines, in this format, is better than one long line. 
https://nixos.org/nixpkgs/manual/#sec-syntax

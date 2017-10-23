From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avian: add meta.maintainers
Date: Mon, 23 Oct 2017 00:32:17 +0000
Message-ID: <30697.rc146150460@nixpkgs.nixlore.dev>
In-Reply-To: <30697.rc146148688@nixpkgs.nixlore.dev>
References: <30697@nixpkgs.nixlore.dev> <30697.rc146148688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30697#discussion_r146150460
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/avian/default.nix b/pkgs/development/compilers/avian/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, zlib, jdk }:
> +{ stdenv, fetchFromGitHub, zlib, jdk, lib }:

👍

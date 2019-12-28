From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 18:27:45 +0000
Message-ID: <75798.rc361807698@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.a244885c63ad@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.a244885c63ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361807698
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/snappy/default.nix b/pkgs/development/libraries/snappy/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, cmake }:
> +{ stdenv, fetchFromGitHub, cmake, static ? false }:

`enableShared`?

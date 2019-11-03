From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of vc4 cross-compile
Date: Sun, 03 Nov 2019 03:03:31 +0000
Message-ID: <72657.rc341833344@nixpkgs.nixlore.dev>
In-Reply-To: <72657.rc341833273@nixpkgs.nixlore.dev>
References: <72657@nixpkgs.nixlore.dev> <72657.rc341833273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72657#discussion_r341833344
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/vc4/binutils.nix b/pkgs/development/misc/vc4/binutils.nix
> @@ -0,0 +1,13 @@
> +{ stdenv, texinfo, vc4-gcc-stage1, vc4-binutils, flex, bison, fetchFromGitHub }:

i need to try deleting things and see what breaks or keeps working

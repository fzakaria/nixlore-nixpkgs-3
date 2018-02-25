From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyarrow
Date: Sun, 25 Feb 2018 23:03:05 +0000
Message-ID: <35589.rc170471831@nixpkgs.nixlore.dev>
In-Reply-To: <35589.patch.9017468055b8@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev> <35589.patch.9017468055b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589#discussion_r170471831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -1,16 +1,21 @@
> -{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake }:
> +{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake, fetchpatch }:

`fetchpatch` isn't used

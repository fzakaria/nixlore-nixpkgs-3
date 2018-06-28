From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hmetis package
Date: Thu, 28 Jun 2018 21:59:41 +0000
Message-ID: <42745.rc198999727@nixpkgs.nixlore.dev>
In-Reply-To: <42745.patch.f5a1cd535ee0@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev> <42745.patch.f5a1cd535ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745#discussion_r198999727
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, patchelf }:
> +
> +stdenv.mkDerivation rec {
> +  name = "hmetis-${version}-i686";

The arch shouldn't be part of the name

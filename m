From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Tue, 17 Oct 2017 16:14:09 +0000
Message-ID: <30503.rc145179853@nixpkgs.nixlore.dev>
In-Reply-To: <30503@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145179853
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexrid/default.nix b/pkgs/development/libraries/openexrid/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, fetchFromGitHub, unzip, re2, openfx, zlib, ilmbase, mesa, openexr }:
> +
> +stdenv.mkDerivation rec
> +{
> +  name = "openexrid-${version}";

Per the [package naming guidelines](https://nixos.org/nixpkgs/manual/#sec-package-naming) I believe the name here should be `openexrid-unstable-${version}`.

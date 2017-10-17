From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Tue, 17 Oct 2017 17:17:09 +0000
Message-ID: <30503.rc145195521@nixpkgs.nixlore.dev>
In-Reply-To: <30503.rc145179853@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev> <30503.rc145179853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145195521
X-GitHub-Login: guibou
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

Corrected. Thank you.

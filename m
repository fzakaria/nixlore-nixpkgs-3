From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Some QuantStack libraries
Date: Sun, 18 Feb 2018 15:53:33 +0000
Message-ID: <35096.rc168956106@nixpkgs.nixlore.dev>
In-Reply-To: <35096.patch.828b48aa1f60@nixpkgs.nixlore.dev>
References: <35096@nixpkgs.nixlore.dev> <35096.patch.828b48aa1f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35096#discussion_r168956106
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, cmake, xtl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.15.4";
> +  name = "xtensor-${version}";
> +

same

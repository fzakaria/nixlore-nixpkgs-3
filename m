From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Some QuantStack libraries
Date: Sun, 18 Feb 2018 15:53:39 +0000
Message-ID: <35096.rc168956113@nixpkgs.nixlore.dev>
In-Reply-To: <35096.patch.828b48aa1f60@nixpkgs.nixlore.dev>
References: <35096@nixpkgs.nixlore.dev> <35096.patch.828b48aa1f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35096#discussion_r168956113
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtl/default.nix b/pkgs/development/libraries/xtl/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchurl, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.4.0";
> +  name = "xtl-${version}";
> +

same

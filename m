From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Sat, 16 Mar 2019 04:19:05 +0000
Message-ID: <56551.rc266188559@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263071739@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263071739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r266188559
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trezorCipherKeyValue/default.nix b/pkgs/tools/misc/trezorCipherKeyValue/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "trezorCipherKeyValue-${version}";
> +  version = "009cfa43c8105bc56e20ce123f8def68b480edd8";

If upstream doesn't have version numbers the convention is to use the commit date as the package version, so no fork needed.

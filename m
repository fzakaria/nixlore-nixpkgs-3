From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Thu, 07 Mar 2019 09:44:15 +0000
Message-ID: <56551.rc263304814@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263071739@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263071739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r263304814
X-GitHub-Login: petrkr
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

I can tag only my forked versions, not origin ones. That will stay on commit version

From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringtun: init at 20190407
Date: Sat, 13 Apr 2019 02:48:20 +0000
Message-ID: <59345.rc275102279@nixpkgs.nixlore.dev>
In-Reply-To: <59345.rc275032459@nixpkgs.nixlore.dev>
References: <59345@nixpkgs.nixlore.dev> <59345.rc275032459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59345#discussion_r275102279
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boringtun/default.nix b/pkgs/tools/networking/boringtun/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "boringtun";
> +  version = "0.2.0";

Thanks for the review!
Let's use `20190407` as version number to indicate that it is an unstable version.

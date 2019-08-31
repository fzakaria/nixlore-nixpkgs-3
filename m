From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ectool: init at 4.9
Date: Sat, 31 Aug 2019 12:05:31 +0000
Message-ID: <66494.rc319721890@nixpkgs.nixlore.dev>
In-Reply-To: <66494.rc319709439@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev> <66494.rc319709439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494#discussion_r319721890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ectool/default.nix b/pkgs/tools/misc/ectool/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ectool";
> +  version = "4.9";
> +
> +  src = fetchurl {
> +    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";

Very valid point, I will look into it in the future.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Sat, 31 Aug 2019 15:55:36 +0000
Message-ID: <67836.rc319728466@nixpkgs.nixlore.dev>
In-Reply-To: <67836@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#discussion_r319728466
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/corebootutils/default.nix b/pkgs/tools/misc/corebootutils/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, fetchurl, zlib, pciutils, coreutils, pmtools, iasl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "corebootutils";

Most distros are calling this "coreboot-utils":

https://repology.org/project/coreboot-utils/versions

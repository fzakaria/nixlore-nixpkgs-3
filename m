From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 21:05:25 +0000
Message-ID: <89034.rc431441674@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc431302522@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc431302522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431441674
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -0,0 +1,92 @@
> +{ stdenv, lib, fetchFromGitHub, fetchurl, buildPythonPackage, zlib, openssl, openssl_1_0_2, pytest, tls-parser }:
> +let
> +  zlibStatic = zlib.override { static = true; splitStaticOutput = false; };

Yes, thanks! Done.

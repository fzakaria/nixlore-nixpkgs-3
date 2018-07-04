From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.pyunbound: 1.6.0 -> 1.7.3
Date: Wed, 04 Jul 2018 14:26:30 +0000
Message-ID: <42952.rc200143494@nixpkgs.nixlore.dev>
In-Reply-To: <42952.rc200053291@nixpkgs.nixlore.dev>
References: <42952@nixpkgs.nixlore.dev> <42952.rc200053291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42952#discussion_r200143494
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
> @@ -5,11 +5,11 @@ let
>  in stdenv.mkDerivation rec {
>    pname = "pyunbound";
>    name = "${pname}-${version}";

This build is not done with `buildPythonApplication` or `buildPythonPackage` so this general nixpkgs python rule does not apply.

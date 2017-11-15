From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 20:12:57 +0000
Message-ID: <31574.rc151239315@nixpkgs.nixlore.dev>
In-Reply-To: <31574.patch.c122dadb51f7@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.patch.c122dadb51f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151239315
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, lib, buildPythonPackage, fetchurl, pythonPackages }:
> +
> +buildPythonPackage rec {
> +  name = "ConfigArgParse-${version}";
> +  version = "0.12.0";
> +
> +  src = fetchurl {

fetchPypi

From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 03:39:00 +0000
Message-ID: <32053.rc153059256@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.c2710cb51e7e@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.c2710cb51e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153059256
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest_helpers_namespace/default.nix b/pkgs/development/python-modules/pytest_helpers_namespace/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, isPyPy, python3, pytest }:
> +
> +with python3.pkgs;

Its better to list all dependencies in the function that returns the derivation.

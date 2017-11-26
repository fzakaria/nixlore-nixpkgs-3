From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 03:42:06 +0000
Message-ID: <32053.rc153059302@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.bf27fbcbfb54@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.bf27fbcbfb54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153059302
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruffus/default.nix b/pkgs/development/python-modules/ruffus/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, isPyPy, python3 }:

Don't pass python versions explicitly when called from `pythonPackages`.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libais: 0.16 -> 0.17
Date: Fri, 30 Mar 2018 15:50:20 +0000
Message-ID: <37876.rc178315924@nixpkgs.nixlore.dev>
In-Reply-To: <37876.patch.e6d4123b961e@nixpkgs.nixlore.dev>
References: <37876@nixpkgs.nixlore.dev> <37876.patch.e6d4123b961e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37876#discussion_r178315924
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libais/default.nix b/pkgs/development/python-modules/libais/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, buildPythonPackage, fetchurl,
> +{ stdenv, buildPythonPackage, fetchPypi,
>    six, pytest, pytestrunner, pytestcov, coverage
>  }:
>  buildPythonPackage rec {
>    pname = "libais";
>    name = "${pname}-${version}";

Drop this line.

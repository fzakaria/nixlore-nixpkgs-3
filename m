From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Thu, 22 Feb 2018 10:04:08 +0000
Message-ID: <34980.rc169906571@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r169906571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchurl, openssl, makeWrapper, buildPythonApplication
> +, pytest, dnspython, pynacl, authres }:
> +
> +let
> +  majorversion = "1.0";
> +  minorversion = "1";

1.0.2 has been released: https://pypi.org/project/authres/

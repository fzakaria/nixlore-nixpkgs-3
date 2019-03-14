From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cbor2: init at 4.1.2
Date: Thu, 14 Mar 2019 10:32:27 +0000
Message-ID: <57507.rc265505521@nixpkgs.nixlore.dev>
In-Reply-To: <57507.patch.c495f56ba470@nixpkgs.nixlore.dev>
References: <57507@nixpkgs.nixlore.dev> <57507.patch.c495f56ba470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57507#discussion_r265505521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pytest, pytestcov, setuptools_scm }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, pytest, pytestcov, setuptools_scm }:
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Wed, 10 Apr 2019 13:45:16 +0000
Message-ID: <59258.rc273966863@nixpkgs.nixlore.dev>
In-Reply-To: <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev> <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#discussion_r273966863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, buildPythonPackage, fetchPypi

```suggestion
{ lib, buildPythonPackage, fetchPypi
```

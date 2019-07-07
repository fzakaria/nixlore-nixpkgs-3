From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.myfitnesspal: init at 1.13.3
Date: Sun, 07 Jul 2019 21:32:36 +0000
Message-ID: <64422.rc300886338@nixpkgs.nixlore.dev>
In-Reply-To: <64422.patch.34f31030b1f8@nixpkgs.nixlore.dev>
References: <64422@nixpkgs.nixlore.dev> <64422.patch.34f31030b1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64422#discussion_r300886338
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/measurement/default.nix b/pkgs/development/python-modules/measurement/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchPypi, buildPythonPackage, pbr, six, sympy }:

```suggestion
{ lib, fetchPypi, buildPythonPackage, pbr, six, sympy }:
```

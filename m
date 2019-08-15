From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.furl
Date: Thu, 15 Aug 2019 15:21:21 +0000
Message-ID: <66675.rc314360997@nixpkgs.nixlore.dev>
In-Reply-To: <66675.patch.0a73127d1c58@nixpkgs.nixlore.dev>
References: <66675@nixpkgs.nixlore.dev> <66675.patch.0a73127d1c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66675#discussion_r314360997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orderedmultidict/default.nix b/pkgs/development/python-modules/orderedmultidict/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonPackages }:

```suggestion
{ stdenv, buildPythonPackage, fetchPypi, flake8, six }:
```

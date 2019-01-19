From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zm-py: init at 0.3.0
Date: Sat, 19 Jan 2019 13:18:04 +0000
Message-ID: <54317.rc249244784@nixpkgs.nixlore.dev>
In-Reply-To: <54317.patch.a7f0a58c4b77@nixpkgs.nixlore.dev>
References: <54317@nixpkgs.nixlore.dev> <54317.patch.a7f0a58c4b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54317#discussion_r249244784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zm-py/default.nix b/pkgs/development/python-modules/zm-py/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchPypi, pkgconfig, fetchpatch, fetchFromGitHub, buildPythonPackage

```suggestion
{ lib, fetchPypi, buildPythonPackage
```

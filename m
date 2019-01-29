From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 21:52:25 +0000
Message-ID: <54813.rc252033004@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.48377df06390@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.48377df06390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r252033004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vagrant/default.nix b/pkgs/development/python-modules/python-vagrant/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, vagrant, fetchPypi, lib }:

```suggestion
{ lib, buildPythonPackage, vagrant, fetchPypi }:
```
The same should be done for the other packages.

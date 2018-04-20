From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Fri, 20 Apr 2018 09:36:10 +0000
Message-ID: <39195.rc182997745@nixpkgs.nixlore.dev>
In-Reply-To: <39195.patch.f396f0937e69@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev> <39195.patch.f396f0937e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#discussion_r182997745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchurl, cffi }:
> +
> +buildPythonPackage rec {
> +  pname = "milksnake";
> +  version = "0.1.1";
> +
> +  src = fetchurl {

Please use `fetchPypi`

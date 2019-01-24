From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kconfiglib: init at 10.36.0
Date: Thu, 24 Jan 2019 15:59:05 +0000
Message-ID: <54537.rc250666673@nixpkgs.nixlore.dev>
In-Reply-To: <54537@nixpkgs.nixlore.dev>
References: <54537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54537#discussion_r250666673
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Kconfiglib/default.nix b/pkgs/development/python-modules/Kconfiglib/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "kconfiglib";
> +  version = "10.36.0";
> +
> +  src = fetchFromGitHub {

Why not `fetchPypi`?

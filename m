From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sat, 31 Mar 2018 22:00:29 +0000
Message-ID: <38245.rc178443104@nixpkgs.nixlore.dev>
In-Reply-To: <38245.patch.6b2bc4b5d195@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev> <38245.patch.6b2bc4b5d195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#discussion_r178443104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, buildPythonPackage, fetchPypi, scikitlearn, pandas, nose, pytest }:
> +
> +buildPythonPackage rec {
> +

unnecessary whitespace

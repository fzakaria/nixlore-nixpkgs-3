From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sslib: init at 0.2.0
Date: Tue, 30 Oct 2018 12:42:35 +0000
Message-ID: <47985.rc229289455@nixpkgs.nixlore.dev>
In-Reply-To: <47985.patch.756b7722cc5b@nixpkgs.nixlore.dev>
References: <47985@nixpkgs.nixlore.dev> <47985.patch.756b7722cc5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47985#discussion_r229289455
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslib/default.nix b/pkgs/development/python-modules/sslib/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchFromGitHub, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  pname = "sslib";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {

Why not `fetchPypi`?

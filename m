From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendropy: init at 4.3.0
Date: Fri, 02 Feb 2018 19:02:25 +0000
Message-ID: <34533.rc165730770@nixpkgs.nixlore.dev>
In-Reply-To: <34533.patch.a6ee80aa18a1@nixpkgs.nixlore.dev>
References: <34533@nixpkgs.nixlore.dev> <34533.patch.a6ee80aa18a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34533#discussion_r165730770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  name    = "${pname}-${version}";

no `name`

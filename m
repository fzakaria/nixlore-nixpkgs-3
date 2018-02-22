From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Thu, 22 Feb 2018 23:02:02 +0000
Message-ID: <34296.rc170121107@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r170121107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misaka/default.nix b/pkgs/development/python-modules/misaka/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchPypi, buildPythonPackage, cffi }:
> +buildPythonPackage rec {
> +  pname = "misaka";
> +  name = "${pname}-${version}";

no `name`

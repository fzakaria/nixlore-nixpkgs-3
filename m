From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Wed, 30 Jan 2019 16:44:53 +0000
Message-ID: <52580.rc252340495@nixpkgs.nixlore.dev>
In-Reply-To: <52580.r198177949@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.r198177949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r252340495
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, jsonschema, pyyaml, six, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "openapi-spec-validator";
> +  version = "0.2.4";
> +

```suggestion

  # we're fetching from GitHub because tests weren't distributed on PyPi
```

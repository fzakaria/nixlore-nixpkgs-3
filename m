From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add astropy to nixpkgs.
Date: Wed, 07 Jun 2017 10:40:04 +0000
Message-ID: <26444.rc120591103@nixpkgs.nixlore.dev>
In-Reply-To: <26444.patch.15c483c4c86c@nixpkgs.nixlore.dev>
References: <26444@nixpkgs.nixlore.dev> <26444.patch.15c483c4c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26444#discussion_r120591103
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchPypi
> +, stdenv 
> +, python3Packages
> +, buildPythonPackage
> +, numpy }:
> +
> +buildPythonPackage rec {
> +    pname = "astropy";

indentation

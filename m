From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Some QuantStack libraries
Date: Sun, 18 Feb 2018 15:54:37 +0000
Message-ID: <35096.rc168956142@nixpkgs.nixlore.dev>
In-Reply-To: <35096.patch.828b48aa1f60@nixpkgs.nixlore.dev>
References: <35096@nixpkgs.nixlore.dev> <35096.patch.828b48aa1f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35096#discussion_r168956142
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, ply, networkx2, decorator, gast, six }:
> +
> +let
> +  pname = "pythran";
> +  version = "0.8.4.post0";
> +in buildPythonPackage rec {
> +  name = "${pname}-${version}";

and remove this

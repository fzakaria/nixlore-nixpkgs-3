From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.salmon and dependencies
Date: Mon, 27 Nov 2017 08:23:25 +0000
Message-ID: <32097.rc153129202@nixpkgs.nixlore.dev>
In-Reply-To: <32097.r79089230@nixpkgs.nixlore.dev>
References: <32097@nixpkgs.nixlore.dev> <32097.r79089230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32097#discussion_r153129202
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "dnspython";

this is a duplicate of the attribute `dns`

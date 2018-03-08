From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyspark
Date: Thu, 08 Mar 2018 15:35:02 +0000
Message-ID: <36529.rc173194218@nixpkgs.nixlore.dev>
In-Reply-To: <36529.patch.4322f2b8c86c@nixpkgs.nixlore.dev>
References: <36529@nixpkgs.nixlore.dev> <36529.patch.4322f2b8c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36529#discussion_r173194218
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py4j/default.nix b/pkgs/development/python-modules/py4j/default.nix
> @@ -0,0 +1,20 @@
> +{ buildPythonPackage, fetchurl, stdenv }:
> +
> +buildPythonPackage rec {
> +  pname = "py4j";
> +
> +  version = "0.10.6";
> +
> +  src = fetchurl {

fetchPypi with `extension = "zip"`;

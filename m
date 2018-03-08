From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyspark
Date: Thu, 08 Mar 2018 15:35:33 +0000
Message-ID: <36529.rc173194420@nixpkgs.nixlore.dev>
In-Reply-To: <36529.patch.2963d76ca34c@nixpkgs.nixlore.dev>
References: <36529@nixpkgs.nixlore.dev> <36529.patch.2963d76ca34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36529#discussion_r173194420
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspark/default.nix b/pkgs/development/python-modules/pyspark/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchurl, stdenv, py4j }:
> +
> +buildPythonPackage rec {
> +  pname = "pyspark";
> +  version = "2.3.0";
> +
> +  src = fetchurl {

fetchPypi

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Thu, 07 Jun 2018 16:24:22 +0000
Message-ID: <41628.rc193810037@nixpkgs.nixlore.dev>
In-Reply-To: <41628.patch.72f051a97025@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev> <41628.patch.72f051a97025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#discussion_r193810037
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
> @@ -0,0 +1,16 @@
> +{ stdenv, fetchPypi, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  pname = "gast";
> +  name = "${pname}-${version}";
> +    version =  "0.2.0";

fix indentation

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Thu, 26 Apr 2018 12:59:14 +0000
Message-ID: <39120.rc184379069@nixpkgs.nixlore.dev>
In-Reply-To: <39120.rc184372128@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev> <39120.rc184372128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#discussion_r184379069
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
> @@ -0,0 +1,22 @@
> +{lib, fetchPypi, buildPythonPackage, numpy }:
> +
> +buildPythonPackage rec {
> +  pname = "uproot";
> +  version = "2.8.18";
> +  name = "${pname}-${version}";

`buildPython*` has been setting `name` automatically for quite some time. Which error are you getting?

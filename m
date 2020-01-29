From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xmlrunner: init at 1.7.7
Date: Wed, 29 Jan 2020 08:19:05 +0000
Message-ID: <78695.rc372241322@nixpkgs.nixlore.dev>
In-Reply-To: <78695.rc371918761@nixpkgs.nixlore.dev>
References: <78695@nixpkgs.nixlore.dev> <78695.rc371918761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78695#discussion_r372241322
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlrunner/default.nix b/pkgs/development/python-modules/xmlrunner/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "xmlrunner";
> +  version = "1.7.7";

Let me figure out if this package is actually needed in our environment, since I am generating Nix expressions for a large number of pip packages so that the Nix-based environment is equivalent (or better) than the existing one.

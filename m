From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Wed, 08 May 2019 19:53:03 +0000
Message-ID: <61094.rc282222918@nixpkgs.nixlore.dev>
In-Reply-To: <61094.patch.184c9dffb87a@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.patch.184c9dffb87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r282222918
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxl3/default.nix b/pkgs/development/python-modules/pyxl3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, unittest2
> +, python
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyxl3";

This probably should be disabled for python 2.7?

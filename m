From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nanotime: init at 0.5.2
Date: Mon, 21 Jan 2019 02:31:13 +0000
Message-ID: <54399.rc249311544@nixpkgs.nixlore.dev>
In-Reply-To: <54399.patch.441a36f2b336@nixpkgs.nixlore.dev>
References: <54399@nixpkgs.nixlore.dev> <54399.patch.441a36f2b336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54399#discussion_r249311544
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanotime/default.nix b/pkgs/development/python-modules/nanotime/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "nanotime";
> +  version = "0.5.2";
> +
> +  src = fetchPypi {

I see a test in the archive and the build output says they aren't being ran.
They say to use `nosetests`.

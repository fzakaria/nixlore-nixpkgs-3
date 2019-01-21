From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nanotime: init at 0.5.2
Date: Mon, 21 Jan 2019 05:34:17 +0000
Message-ID: <54399.rc249328999@nixpkgs.nixlore.dev>
In-Reply-To: <54399.rc249311544@nixpkgs.nixlore.dev>
References: <54399@nixpkgs.nixlore.dev> <54399.rc249311544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54399#discussion_r249328999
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

Sounds good.

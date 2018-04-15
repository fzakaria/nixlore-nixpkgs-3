From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 13:50:50 +0000
Message-ID: <38957.rc181583682@nixpkgs.nixlore.dev>
In-Reply-To: <38957.patch.6392fb3d6ca5@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev> <38957.patch.6392fb3d6ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#discussion_r181583682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysensors/default.nix b/pkgs/development/python-modules/pysensors/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, buildPythonPackage, python, fetchFromGitHub, lm_sensors }:
> +buildPythonPackage rec {
> +  version = "2018-04-15";

I think this should rather be `2017-07-13`.

From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Mon, 30 Mar 2020 16:59:49 +0000
Message-ID: <83787.rc400348812@nixpkgs.nixlore.dev>
In-Reply-To: <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev> <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#discussion_r400348812
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fcmaes/default.nix b/pkgs/development/python-modules/fcmaes/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, buildPythonPackage, cmake, fetchPypi, python, armadillo, scipy, mkl }:

Break onto separate lines. e.g.

```
{ lib
, buildPythonPackage
, ...
}:

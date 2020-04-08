From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Wed, 08 Apr 2020 12:21:45 +0000
Message-ID: <83787.rc405482006@nixpkgs.nixlore.dev>
In-Reply-To: <83787.rc405049612@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev> <83787.rc405049612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#discussion_r405482006
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fcmaes/default.nix b/pkgs/development/python-modules/fcmaes/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, mkl
> +, pytestCheckHook
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fcmaes";
> +  version = "0.9.5.7";

isPy27 added

for python38, I tried `nix-build -A python38Packages.fcmaes` and `nixpkgs-review pr 83787` but I didn't get the error

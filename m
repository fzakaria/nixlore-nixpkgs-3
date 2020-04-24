From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Fri, 24 Apr 2020 18:33:12 +0000
Message-ID: <85810.rc414781399@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r400177147@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r400177147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r414781399
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/z3-solver/default.nix b/pkgs/development/python-modules/z3-solver/default.nix
> @@ -0,0 +1,29 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, lib
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "z3-solver";

I think z3 is already a python package as ``pythonPackages.z3``
https://github.com/NixOS/nixpkgs/blob/acdd2395784f0aae02f9eb364071aeda00f199cd/pkgs/top-level/python-packages.nix#L7226-L7228

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:40:20 +0000
Message-ID: <37372.rc175419963@nixpkgs.nixlore.dev>
In-Reply-To: <37372.patch.f663b1b09db5@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.patch.f663b1b09db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175419963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pyutilib
> +, ply
> +, appdirs
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Pyomo";
> +  name = "${pname}-${version}";

Leave this line out.
